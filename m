From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.6.0-4.8.3
Date: Mon, 25 Aug 2025 11:18:34 +0000
Message-ID: <436748.patch.5d44953b5ca1@nixpkgs.nixlore.dev>
In-Reply-To: <436748@nixpkgs.nixlore.dev>
References: <436748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436748/commits/5d44953b5ca1837a41f16c90139805f7ea550cc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
index ea877b581c35..8de642d131bf 100644
--- a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
@@ -10,13 +10,13 @@ buildGoModule rec {
 
   # The first portion of this version string corresponds to a compatible DCGM
   # version.
-  version = "4.3.1-4.4.0"; # N.B: If you change this, update dcgm as well to the matching version.
+  version = "4.6.0-4.8.3"; # N.B: If you change this, update dcgm as well to the matching version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "dcgm-exporter";
     tag = version;
-    hash = "sha256-NafQWP1NxHTwmOND8ovy3oVia7qq0rCwZYE3VNlMBKQ=";
+    hash = "sha256-SUnR+1Z74nHXWaY2brWy6KYV8K3SvFG6e3wNRGYvmlw=";
   };
 
   env.CGO_LDFLAGS = "-ldcgm";
@@ -29,7 +29,7 @@ buildGoModule rec {
   # symbols are available on startup.
   hardeningDisable = [ "bindnow" ];
 
-  vendorHash = "sha256-BfHC49Dzb4ArXK87JKD+aYEHR5HUS5NL0fEHa0jOCYM=";
+  vendorHash = "sha256-35gmJtiOiVzEND7u2VtPStoRVZJ6bSww8Ah7nKqFh7I=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath

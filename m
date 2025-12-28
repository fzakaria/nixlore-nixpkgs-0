From: "Collin Arnett" <collin@arnett.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-dcgm-exporter: 4.3.1-4.4.0 -> 4.4.2-4.7.1
Date: Sun, 28 Dec 2025 04:56:53 +0000
Message-ID: <474721.patch.83b270d05f14@nixpkgs.nixlore.dev>
In-Reply-To: <474721@nixpkgs.nixlore.dev>
References: <474721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474721/commits/83b270d05f141a027faef8e5d4f1cd1ce9ee4bba
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
index 03be768cb83c..26081a095b10 100644
--- a/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dcgm-exporter/package.nix
@@ -10,13 +10,13 @@ buildGoModule rec {
 
   # The first portion of this version string corresponds to a compatible DCGM
   # version.
-  version = "4.3.1-4.4.0"; # N.B: If you change this, update dcgm as well to the matching version.
+  version = "4.4.2-4.7.1"; # N.B: If you change this, update dcgm as well to the matching version.
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "dcgm-exporter";
     tag = version;
-    hash = "sha256-NafQWP1NxHTwmOND8ovy3oVia7qq0rCwZYE3VNlMBKQ=";
+    hash = "sha256-6k0FtCEunzOzCCbyjzZphbT6t9e+7jKScdK1jCa1gSE=";
   };
 
   CGO_LDFLAGS = "-ldcgm";
@@ -29,7 +29,7 @@ buildGoModule rec {
   # symbols are available on startup.
   hardeningDisable = [ "bindnow" ];
 
-  vendorHash = "sha256-BfHC49Dzb4ArXK87JKD+aYEHR5HUS5NL0fEHa0jOCYM=";
+  vendorHash = "sha256-OkCNnIZg/Nqu5iieNjzghLidMJCiIZXi26q5BphTU+c=";
 
   nativeBuildInputs = [
     autoAddDriverRunpath

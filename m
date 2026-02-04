From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redka: 0.6.0 -> 1.0.1
Date: Wed, 04 Feb 2026 16:27:52 +0000
Message-ID: <486963.patch.6dcc1a0d7f49@nixpkgs.nixlore.dev>
In-Reply-To: <486963@nixpkgs.nixlore.dev>
References: <486963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486963/commits/6dcc1a0d7f49d9ef3aef9ac2537ef454402a3535
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redka/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redka/package.nix b/pkgs/by-name/re/redka/package.nix
index 6aab01702841..debcd79b3af5 100644
--- a/pkgs/by-name/re/redka/package.nix
+++ b/pkgs/by-name/re/redka/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "redka";
-  version = "0.6.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "nalgeon";
     repo = "redka";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8p1riY5tCLhNWbXGmMEolqVVyjeKmc0WSaTI7lLZhJk=";
+    hash = "sha256-ALmRlikIFClzd/bghD3IUolnl3haFhKN+maqaP06dFY=";
   };
 
-  vendorHash = "sha256-vtCUDRBVbG7xocE7yUDktUSzEEc5af75R7rmcabu/sQ=";
+  vendorHash = "sha256-76mkNwmqOQCMLoWQr1ExZ2hS5YqiCj7gHQLvMl/wXbY=";
 
   subPackages = [
     "cmd/redka"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: 2.4.0 -> 2.5.0
Date: Wed, 18 Nov 2026 05:41:36 +0000
Message-ID: <589761.patch.6c29ce8d4156@nixpkgs.nixlore.dev>
In-Reply-To: <589761@nixpkgs.nixlore.dev>
References: <589761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589761/commits/6c29ce8d4156729c2aa973163cbc0a8e4cce77c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 72d40441c15b..b918801991f1 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -18,16 +18,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cliamp";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "bjarneo";
     repo = "cliamp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HiJn9Lj5UB3tFIOzfNtGkxC0UO8de55a23jm71XZZZQ=";
+    hash = "sha256-ESxIsVzJvtgvyHKldb7wlQnfrTnavUT6/oqal4KWCs0=";
   };
 
-  vendorHash = "sha256-cvy2zEPvhmWb/bBOEt6Q/X4gSVzbplMuZLZpgnebB9g=";
+  vendorHash = "sha256-pjIjLm8pnegxk5+FI9zElYKf7AHitSrc4AKMD67kOwQ=";
 
   ldflags = [
     "-s"

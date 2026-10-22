From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcd: 0.26.2 -> 0.27.0
Date: Thu, 22 Oct 2026 02:51:33 +0000
Message-ID: <577165.patch.b8448d49b809@nixpkgs.nixlore.dev>
In-Reply-To: <577165@nixpkgs.nixlore.dev>
References: <577165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577165/commits/b8448d49b809d0558fd8e75ac62263c930a89462
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bt/btcd/package.nix b/pkgs/by-name/bt/btcd/package.nix
index 3f44224f1d2a..c23d1fb6593d 100644
--- a/pkgs/by-name/bt/btcd/package.nix
+++ b/pkgs/by-name/bt/btcd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "btcd";
-  version = "0.26.2";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "btcsuite";
     repo = "btcd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0FTWF+9lOLcSCyyvh8SDayikgOKeNO2R64SOHl4lh6s=";
+    hash = "sha256-RgoUbHpIujBM6AkqBsR406V/20OUrXYelyqfTPXI0j4=";
   };
 
-  vendorHash = "sha256-U9Mk642wMhz/Ld/9e7FKjPm7jGR8toQB+bQi/z4GHiA=";
+  vendorHash = "sha256-p99OSye1UowSY3v+SUUyKv8NHGciWcd5sHYAwlDc2WI=";
 
   subPackages = [
     "."

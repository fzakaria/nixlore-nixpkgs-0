From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwz: 0.16 -> 0.17
Date: Sun, 12 Jul 2026 00:33:51 +0000
Message-ID: <540911.patch.f583642a9a3d@nixpkgs.nixlore.dev>
In-Reply-To: <540911@nixpkgs.nixlore.dev>
References: <540911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540911/commits/f583642a9a3d89a35ea8176fe333881dce41524d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwz/package.nix b/pkgs/by-name/dw/dwz/package.nix
index 9e7c88f55971..93ec4cf9c063 100644
--- a/pkgs/by-name/dw/dwz/package.nix
+++ b/pkgs/by-name/dw/dwz/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dwz";
-  version = "0.16";
+  version = "0.17";
 
   src = fetchurl {
     url = "https://www.sourceware.org/ftp/dwz/releases/dwz-${finalAttrs.version}.tar.gz";
-    hash = "sha256-R1hT4bSebtjMLQqQnHpPwcxXHrzPxmJ4/UM0Lb4n1Q4=";
+    hash = "sha256-hJVMWmi/whF4x+BQx/BCmrJ80wLO4maPSRy4uUq2XVU=";
   };
 
   postPatch = ''

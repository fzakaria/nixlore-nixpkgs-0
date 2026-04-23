From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tacacsplus: 4.0.4.28 -> 4.0.4.31
Date: Thu, 23 Apr 2026 19:27:53 +0000
Message-ID: <512880.patch.9efb6e9d621d@nixpkgs.nixlore.dev>
In-Reply-To: <512880@nixpkgs.nixlore.dev>
References: <512880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512880/commits/9efb6e9d621d55fcbb9ba4c9ea0364d8074b1f11
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacacsplus/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tacacsplus/package.nix b/pkgs/by-name/ta/tacacsplus/package.nix
index 0d977c193829..354febbd8fd2 100644
--- a/pkgs/by-name/ta/tacacsplus/package.nix
+++ b/pkgs/by-name/ta/tacacsplus/package.nix
@@ -6,18 +6,17 @@
   bison,
   perl,
   libnsl,
-  # --with-libwrap=yes is currently broken, TODO unbreak
-  withLibWrap ? false,
+  withLibWrap ? true,
   tcp_wrappers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tacacsplus";
-  version = "4.0.4.28";
+  version = "4.0.4.31";
 
   src = fetchurl {
     url = "ftp://ftp.shrubbery.net/pub/tac_plus/tacacs-F${finalAttrs.version}.tar.gz";
-    hash = "sha256-FH8tyY0m0vk/Crp2yYjO0Zb/4cAB3C6R94ihosdHIZ4=";
+    hash = "sha256-MKad/Ax1vbz7GPV23l79cq6qBwnDGMBPFTcjn0UeyA8=";
   };
 
   nativeBuildInputs = [

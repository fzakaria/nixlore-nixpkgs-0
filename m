From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fldigi: 4.2.11 -> 4.2.13
Date: Fri, 10 Jul 2026 12:44:25 +0000
Message-ID: <540328.patch.e74bc3aa0c56@nixpkgs.nixlore.dev>
In-Reply-To: <540328@nixpkgs.nixlore.dev>
References: <540328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540328/commits/e74bc3aa0c56c1b57b815c5406dbdc8dac8f9dcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fldigi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fldigi/package.nix b/pkgs/by-name/fl/fldigi/package.nix
index af7668fb45dc..9f54d31cbff7 100644
--- a/pkgs/by-name/fl/fldigi/package.nix
+++ b/pkgs/by-name/fl/fldigi/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fldigi";
-  version = "4.2.11";
+  version = "4.2.13";
 
   src = fetchurl {
     url = "mirror://sourceforge/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dis3D/6crnc6KgO1EtC3JC5+kEB8EdWrvS0xrmUBZk8=";
+    hash = "sha256-oejZkDWc6cDM4861EW/Qz3LJVSiWl2aJhkDKbKLbqNQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];

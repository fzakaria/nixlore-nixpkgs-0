From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-fileupload: 1.5 -> 1.6.0
Date: Fri, 23 Oct 2026 00:55:23 +0000
Message-ID: <577592.patch.5f7af394fd28@nixpkgs.nixlore.dev>
In-Reply-To: <577592@nixpkgs.nixlore.dev>
References: <577592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577592/commits/5f7af394fd285cd24f9e570adfce2365e8d395c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-fileupload/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-fileupload/package.nix b/pkgs/by-name/co/commons-fileupload/package.nix
index f0aaaf9a1129..ffb2831856cf 100644
--- a/pkgs/by-name/co/commons-fileupload/package.nix
+++ b/pkgs/by-name/co/commons-fileupload/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5";
+  version = "1.6.0";
   pname = "commons-fileupload";
 
   src = fetchurl {
     url = "mirror://apache/commons/fileupload/binaries/commons-fileupload-${finalAttrs.version}-bin.tar.gz";
-    sha256 = "sha256-r7EGiih4qOCbjaL7Wg+plbe0m3CuFWXs/RmbfGLmj1g=";
+    sha256 = "sha256-e9xL9cZgke+9a6eicknAe80ngv/mOnsi4Jm9uq8jmZU=";
   };
   installPhase = ''
     tar xf ${finalAttrs.src}

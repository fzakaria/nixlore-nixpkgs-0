From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redux: 1.3.5 -> 1.4.1
Date: Fri, 18 Jul 2025 02:32:22 +0000
Message-ID: <426262.patch.47498b82b464@nixpkgs.nixlore.dev>
In-Reply-To: <426262@nixpkgs.nixlore.dev>
References: <426262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426262/commits/47498b82b4648f9413021ca8ea3c5fca8f50e743
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redux/package.nix b/pkgs/by-name/re/redux/package.nix
index 5c282338ec1d..898ab2d94097 100644
--- a/pkgs/by-name/re/redux/package.nix
+++ b/pkgs/by-name/re/redux/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "redux";
-  version = "1.3.5";
+  version = "1.4.1";
 
   src =
     if releasePath != null then
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
             lib.replaceStrings [ "." ] [ "_" ] version
           }_Demo_Linux_x86_64.tar.gz"
         ];
-        sha256 = "sha256-eznsdLzgdJ7MyWe5WAEg1MHId5VlfyanoZ6+I9nI/0I=";
+        sha256 = "sha256-q9hxDI8tgjIFaZyrguXn57C4vh0oeSQBY8koq8cPDlg=";
       };
 
   nativeBuildInputs = [

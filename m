From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbutils: 019 -> 020
Date: Tue, 27 Oct 2026 22:41:52 +0000
Message-ID: <579826.patch.08ec2bfd2805@nixpkgs.nixlore.dev>
In-Reply-To: <579826@nixpkgs.nixlore.dev>
References: <579826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579826/commits/08ec2bfd280598c53b707ba6f9d98e3d5d3af72b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/gregkh/usbutils/compare/v019...v020
---
 pkgs/by-name/us/usbutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index dd790cdc00d2..dab271af50d4 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "usbutils";
-  version = "019";
+  version = "020";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/usb/usbutils/usbutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZZ9AxEDjG6hlxSyBijPTumqXNJ4zU/ixmFF5yyqnHsU=";
+    hash = "sha256-ICh9aPzZ67UKBboGRaSvdYO9jfxzByFboSHkvG0FeqE=";
   };
 
   patches = [

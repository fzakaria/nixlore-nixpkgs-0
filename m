From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfontsel: 1.1.1 -> 1.1.2
Date: Sun, 05 Jul 2026 00:01:32 +0000
Message-ID: <538537.patch.1d5b3ed8fe0a@nixpkgs.nixlore.dev>
In-Reply-To: <538537@nixpkgs.nixlore.dev>
References: <538537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538537/commits/1d5b3ed8fe0a21478c7b244a9a6f249e5a387d6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfontsel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfontsel/package.nix b/pkgs/by-name/xf/xfontsel/package.nix
index 40197dd67eaf..48f6c5946e40 100644
--- a/pkgs/by-name/xf/xfontsel/package.nix
+++ b/pkgs/by-name/xf/xfontsel/package.nix
@@ -14,11 +14,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfontsel";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xfontsel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ekuGZYp3ASU+0P6KZkceVOTKy7pm1yePF1nTs6M6Ask=";
+    hash = "sha256-eP8Bh1fHsiE3z101Ju9ek4i8DN6tHwDa8siY4uJ0VT8=";
   };
 
   nativeBuildInputs = [

From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_the-foundation:_1.13.1_=E2=86=92_1.14.1?=
Date: Sun, 08 Nov 2026 12:16:31 +0000
Message-ID: <584925.patch.cf3894b28be7@nixpkgs.nixlore.dev>
In-Reply-To: <584925@nixpkgs.nixlore.dev>
References: <584925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584925/commits/cf3894b28be789bf41d3aebf5ce26ad44cadd9b3
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/the-foundation/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/the-foundation/package.nix b/pkgs/by-name/th/the-foundation/package.nix
index 76f7d3f5f163..830d0a093fe7 100644
--- a/pkgs/by-name/th/the-foundation/package.nix
+++ b/pkgs/by-name/th/the-foundation/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "the-foundation";
-  version = "1.13.1";
+  version = "1.14.1";
 
   src = fetchFromCodeberg {
     owner = "skyjake";
     repo = "the_Foundation";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-j8AeJdCjGxjsy6R+MFuWqXfYEFISfQqg2SlqiRx6G/k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8hnya1VDEAJjHpJyZIrfAmaRcABFClRgVP5s1GsdfcE=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Opinionated C11 library for low-level functionality";
-    homepage = "https://git.skyjake.fi/skyjake/the_Foundation";
+    homepage = "https://codeberg.org/skyjake/the_Foundation";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: migrate to typescript 7
Date: Sun, 06 Sep 2026 12:56:37 +0000
Message-ID: <560538.patch.28599b940cb2@nixpkgs.nixlore.dev>
In-Reply-To: <560538@nixpkgs.nixlore.dev>
References: <560538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560538/commits/28599b940cb210193cb4cc21f2f9bcf44706648a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/element-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 975a57b61319..619fa9223a99 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -8,7 +8,7 @@
   electron_42,
   element-web,
   callPackage,
-  typescript_5,
+  typescript_7,
   tsx,
   sqlcipher,
   # command line arguments which are always set
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     nodejs
     makeWrapper
-    typescript_5
+    typescript_7
     pnpm
     pnpmConfigHook
     tsx

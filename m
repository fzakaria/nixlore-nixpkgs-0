From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nautilus: 50.3.1 -> 50.4
Date: Sun, 18 Oct 2026 21:18:19 +0000
Message-ID: <575751.patch.c111d3f32512@nixpkgs.nixlore.dev>
In-Reply-To: <575751@nixpkgs.nixlore.dev>
References: <575751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575751/commits/c111d3f3251221d58f45252754d09ea97e22f138
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/nautilus/-/compare/50.3.1...50.4

Not-cherry-picked-because: GNOME 50.6 will only reach stable
---
 pkgs/by-name/na/nautilus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index efed7a6145f7..24662532d332 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -44,7 +44,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "50.3.1";
+  version = "50.4";
 
   outputs = [
     "out"
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cdVHA8xglduCm6oTrZ2FPRi0nLhMrj4Lkn7W889nmh8=";
+    hash = "sha256-OtdLVZ+ZpwWfIDaHFT7YX6jXXpM+RZhyMlRfcNuD/lU=";
   };
 
   patches = [

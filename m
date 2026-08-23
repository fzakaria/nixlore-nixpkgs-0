From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bochs: 3.0 -> 3.1
Date: Sun, 23 Aug 2026 13:43:29 +0000
Message-ID: <555747.patch.5b1084e6843e@nixpkgs.nixlore.dev>
In-Reply-To: <555747@nixpkgs.nixlore.dev>
References: <555747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555747/commits/5b1084e6843e50e26a3846eb4609892596455347
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bochs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
index d4026a16cfa4..3cac7ca48134 100644
--- a/pkgs/by-name/bo/bochs/package.nix
+++ b/pkgs/by-name/bo/bochs/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bochs";
-  version = "3.0";
+  version = "3.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/bochs/bochs/${finalAttrs.version}/bochs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-y29UK1HzWizJIGsqmA21YCt80bfPLk7U8Ras1VB3gao=";
+    hash = "sha256-FKr3jb4TN5h5I//8TnqWKuVqvPmodHSs455ZP5+E7oQ=";
   };
   # Fix build on darwin, remove on next version
   # https://sourceforge.net/p/bochs/bugs/1466/

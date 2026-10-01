From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yarr:_2.8_=E2=86=92_2.9?=
Date: Thu, 01 Oct 2026 18:43:31 +0000
Message-ID: <569125.patch.11d7fc482dc2@nixpkgs.nixlore.dev>
In-Reply-To: <569125@nixpkgs.nixlore.dev>
References: <569125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569125/commits/11d7fc482dc283d4965c29c2e91289245d150781
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index 61a67c0ca872..c9b1d691303a 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -11,19 +11,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "yarr";
-  version = "2.8";
+  version = "2.9";
 
   src = fetchFromGitHub {
     owner = "nkanaev";
     repo = "yarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9JzwuDaU/dV9SXBL5cAiDl0lehfFZMnClYS94dlUh88=";
+    hash = "sha256-NvYcl+i3JW18zjYUT1C+ksMJgUJQGP+90UhTQkZRhD4=";
   };
 
   assets = buildNpmPackage {
     pname = "${finalAttrs.pname}-assets";
     inherit (finalAttrs) version src;
-    npmDepsHash = "sha256-1WUzvlllmQhtJ2k2rw+SzBu5ktwIFaATMSNZWq9EU0k=";
+    npmDepsHash = "sha256-T0KGV5fkroPp9K5cRp5CEnDku1nNzwTW9lUxXQFAQZc=";
     installPhase = ''
       runHook preInstall
       cp -r src/assets/static "$out"

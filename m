From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoprefixer: 10.7.0 -> 10.7.1
Date: Mon, 07 Dec 2026 00:06:33 +0000
Message-ID: <598515.patch.a5f6a8c912f2@nixpkgs.nixlore.dev>
In-Reply-To: <598515@nixpkgs.nixlore.dev>
References: <598515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598515/commits/a5f6a8c912f2e28987595e206800d60883912033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autoprefixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
index 41d1ba8f3677..2879e02ea0a0 100644
--- a/pkgs/by-name/au/autoprefixer/package.nix
+++ b/pkgs/by-name/au/autoprefixer/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "autoprefixer";
-  version = "10.7.0";
+  version = "10.7.1";
 
   src = fetchFromGitHub {
     owner = "postcss";
     repo = "autoprefixer";
     tag = finalAttrs.version;
-    hash = "sha256-ZVgNKrZryKAJPVLx/oRO9EGIe/2lRM/94y/j9tzSEW0=";
+    hash = "sha256-lcisYR9UBO1JAFKhIJigxQB4Jffjws4DLvTMRXzoKV8=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-FKeUTciCLKWiWUcL8tvpOBr8JDkLNUExh4ByPkNcPmo=";
+    hash = "sha256-vsP8erQZcoJAeaNEIhQDCJvRckG5zgT7LSlFpN0O0Ow=";
   };
 
   installPhase = ''

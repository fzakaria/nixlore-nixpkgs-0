From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluesky-pds: 0.4.204 -> 0.4.208
Date: Sat, 14 Feb 2026 19:01:56 +0000
Message-ID: <490472.patch.599c235eb78a@nixpkgs.nixlore.dev>
In-Reply-To: <490472@nixpkgs.nixlore.dev>
References: <490472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490472/commits/599c235eb78af09ae0ed3669a99751a1527d2749
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluesky-social/pds/compare/v0.4.204...v0.4.208
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 57a80857b04e..b146dc58b705 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -27,13 +27,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pds";
-  version = "0.4.204";
+  version = "0.4.208";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "pds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jYCMwHKKFIsfOgGYiKVrWtIT7atPA8NsetvfjDW05yE=";
+    hash = "sha256-/porufe1XVtjEFMOv40+1G1n5WgaAJIvOv/KWkKgxuQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/service";
@@ -62,8 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
       sourceRoot
       ;
     pnpm = pnpm_9;
-    fetcherVersion = 2;
-    hash = "sha256-G6xZfbfz+jud1N6lxwp5FA5baAkFwmofejsPt/Gaze8=";
+    fetcherVersion = 3;
+    hash = "sha256-TZ+lUdICkLZfHPvU1qEUeB3wasBKJpGo2lMk4eeyjas=";
   };
 
   buildPhase = ''

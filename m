From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: 1.34.1 -> 1.36.0
Date: Sat, 29 Aug 2026 03:17:00 +0000
Message-ID: <557591.patch.d50bfbc86303@nixpkgs.nixlore.dev>
In-Reply-To: <557591@nixpkgs.nixlore.dev>
References: <557591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557591/commits/d50bfbc863032379f0d9dc39485c2e87e9b5b18f
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkquake/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vk/vkquake/package.nix b/pkgs/by-name/vk/vkquake/package.nix
index 176dc4d2ac6c..32bd16a4de3c 100644
--- a/pkgs/by-name/vk/vkquake/package.nix
+++ b/pkgs/by-name/vk/vkquake/package.nix
@@ -1,5 +1,5 @@
 {
-  SDL2,
+  sdl3,
   fetchFromGitHub,
   flac,
   glslang,
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vkquake";
-  version = "1.34.1";
+  version = "1.36.0";
 
   src = fetchFromGitHub {
     owner = "Novum";
     repo = "vkQuake";
     tag = finalAttrs.version;
-    hash = "sha256-vCjL8zDf+VJjYHQoXPY9kqrAiU7HA7avJcOx6v2Jujg=";
+    hash = "sha256-fdethtp6esp+44KBS9oeZ1To+B/WFVd/+bUUJGYPQ5E=";
   };
 
   nativeBuildInputs = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    SDL2
+    sdl3
     flac
     gzip
     libmpg123

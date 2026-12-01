From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgedoc: 1.12.0 -> 1.12.3
Date: Tue, 01 Dec 2026 12:35:27 +0000
Message-ID: <596090.patch.ab0e033af4d5@nixpkgs.nixlore.dev>
In-Reply-To: <596090@nixpkgs.nixlore.dev>
References: <596090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596090/commits/ab0e033af4d52728a8761e1ef4c325de8fb0f428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hedgedoc/hedgedoc/releases/tag/1.12.3
(cherry picked from commit 8c10034f4b4a28f5b386e654b167ccfa2922c64e)
---
 pkgs/by-name/he/hedgedoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hedgedoc/package.nix b/pkgs/by-name/he/hedgedoc/package.nix
index 0a73c3c2f2c7..36de8a8f1a6d 100644
--- a/pkgs/by-name/he/hedgedoc/package.nix
+++ b/pkgs/by-name/he/hedgedoc/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hedgedoc";
-  version = "1.12.0";
+  version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "hedgedoc";
     repo = "hedgedoc";
     tag = finalAttrs.version;
-    hash = "sha256-sKmy80FO5cp2aKoirtzaPmf2IqTn5yLUkbakIZMa5aQ=";
+    hash = "sha256-QeFhPGqjtOf0a+WNrAgYLteXFxZNxL8h9kNQ8bFaC30=";
 
     # Remove after https://github.com/hedgedoc/hedgedoc/commit/6e6536df1b7b8e1ad30a0929be5b851eef98029f is released
     postFetch = ''
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-OywEJNs1DwUnPPjW2CzEYKhfHz03EcSEJ1PUWx8DGUI=";
+    hash = "sha256-OQWk8nkQq4++SapiiXcrtUfsR3tcnxT0G8kHGXNX1RE=";
   };
 
   nativeBuildInputs = [

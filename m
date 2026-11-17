From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: 21.1.2 -> 21.2
Date: Tue, 17 Nov 2026 03:44:16 +0000
Message-ID: <589299.patch.251cdcf3ed83@nixpkgs.nixlore.dev>
In-Reply-To: <589299@nixpkgs.nixlore.dev>
References: <589299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589299/commits/251cdcf3ed83e28b4dec8d20142bbc9b9ecc70fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 21ce5d27219f..3084dd8dfa9b 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -56,7 +56,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "21.1.2";
+      version = "21.2";
 
       nativeBuildInputs = [
         appimageTools.appimage-exec
@@ -78,9 +78,9 @@ let
             outputHashAlgo = "sha256";
             outputHash =
               if studioVariant then
-                "sha256-65cKds8/Sf9OcLIvgoX8mDSUIv2wjq/bicgS7RdEapY="
+                "sha256-t4vrDa2LmDoBd0NVV+jQkg68X9KmQbuUXquRgjVLYGM="
               else
-                "sha256-NBLM7UyaVEwG4801p9fXWpeKgPPaG/p1pFJZFhXQnq0=";
+                "sha256-H4LJV9J0tI1XE3yTd2n2r6eIM2VWQGQrPerEkKlHMtU=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 

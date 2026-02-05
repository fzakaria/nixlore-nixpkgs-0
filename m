From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] davinci-resolve: 21.2 -> 21.2.1
Date: Thu, 05 Feb 2026 16:51:46 +0000
Message-ID: <487343.patch.5e3b9d4938e0@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/5e3b9d4938e04ec37200889af00009c14e11ab3f
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 3084dd8dfa9b..dc1d48debd2e 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -56,7 +56,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "21.2";
+      version = "21.2.1";
 
       nativeBuildInputs = [
         appimageTools.appimage-exec
@@ -78,9 +78,9 @@ let
             outputHashAlgo = "sha256";
             outputHash =
               if studioVariant then
-                "sha256-t4vrDa2LmDoBd0NVV+jQkg68X9KmQbuUXquRgjVLYGM="
+                "sha256-/6CFl4cybpEnJ6sCkXOZsmEXn3ccJRQZDD7O6iBo44I="
               else
-                "sha256-H4LJV9J0tI1XE3yTd2n2r6eIM2VWQGQrPerEkKlHMtU=";
+                "sha256-sIL8Mb2Yemggn48zX92YbUsm1McwVWfdXK9tSgoJ5Ec=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 

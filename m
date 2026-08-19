From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bytecode-viewer: 2.12 -> 2.13.2
Date: Wed, 19 Aug 2026 11:50:35 +0000
Message-ID: <554263.patch.69402619db6d@nixpkgs.nixlore.dev>
In-Reply-To: <554263@nixpkgs.nixlore.dev>
References: <554263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554263/commits/69402619db6d26cca3286b459cee543f13be2c0b
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/bytecode-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
index 2fc9eef6c4d4..f62eb7a8966b 100644
--- a/pkgs/by-name/by/bytecode-viewer/package.nix
+++ b/pkgs/by-name/by/bytecode-viewer/package.nix
@@ -11,13 +11,13 @@
 
 maven.buildMavenPackage rec {
   pname = "bytecode-viewer";
-  version = "2.12";
+  version = "2.13.2";
 
   src = fetchFromGitHub {
     owner = "Konloch";
     repo = "bytecode-viewer";
     rev = "v${version}";
-    hash = "sha256-opAUmkEcWPOrcxAL+I1rBQXwHmvzbu0+InTnsg9r+z8=";
+    hash = "sha256-PWL9fFBWksIfCZuVH/QV0j47stZ4CFY24SIunp+DuUI=";
   };
 
   desktopItems = [
@@ -37,7 +37,7 @@ maven.buildMavenPackage rec {
     ./make-deterministic.patch
   ];
 
-  mvnHash = "sha256-iAxzFq8nR9UiH8y3ZWmGuChZEMwQBAkN8wD+t9q/RWY=";
+  mvnHash = "sha256-NmSme8Jea2VGE0HvdqfhAs+CI1ZD+5jqD06pFSfSr1o=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 

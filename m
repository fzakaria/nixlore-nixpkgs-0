From: "Svecco (Chenrui Wu)" <chenrui@svecco.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daed: 1.0.0 -> 1.21.1
Date: Fri, 12 Dec 2025 11:58:34 +0000
Message-ID: <470125.patch.4ca72cf4b0f6@nixpkgs.nixlore.dev>
In-Reply-To: <470125@nixpkgs.nixlore.dev>
References: <470125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470125/commits/4ca72cf4b0f6df02d2a6c5f1f6f1652c739c1251
X-GitHub-Login: Jysve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daed/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
index a6ebfd9ee257..9ef305392aca 100644
--- a/pkgs/by-name/da/daed/package.nix
+++ b/pkgs/by-name/da/daed/package.nix
@@ -12,13 +12,13 @@
 
 let
   pname = "daed";
-  version = "1.0.0";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "daeuniverse";
     repo = "daed";
     tag = "v${version}";
-    hash = "sha256-WaybToEcFrKOcJ+vfCTc9uyHkTPOrcAEw9lZFEIBPgY=";
+    hash = "sha256-d8qNM9GQCzZvjH81+i28fhAt3Kyd0k5q4HlxL4js62w=";
     fetchSubmodules = true;
   };
 
@@ -28,7 +28,7 @@ let
     pnpmDeps = pnpm_9.fetchDeps {
       inherit pname version src;
       fetcherVersion = 1;
-      hash = "sha256-+yLpSbDzr1OV/bmUUg6drOvK1ok3cBd+RRV7Qrrlp+Q=";
+      hash = "sha256-kmVzgFGw0jvRn554+qKCB9VQQq+jdA7o+D/VsVapQLU=";
     };
 
     nativeBuildInputs = [
@@ -47,7 +47,7 @@ let
     installPhase = ''
       runHook preInstall
 
-      cp -R dist $out
+      cp -R apps/web/dist $out
 
       runHook postInstall
     '';
@@ -64,7 +64,7 @@ buildGoModule rec {
 
   sourceRoot = "${src.name}/wing";
 
-  vendorHash = "sha256-+uf8PJQvsJMUyQ6W+nDfdwrxBO2YRUL328ajTJpVDZk=";
+  vendorHash = "sha256-l7jgMvrbpOY2+cvnc0e5cvSgKVm4GcWC+bPbff+PE80=";
 
   proxyVendor = true;
 

From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.29.3 -> 1.30.2
Date: Thu, 26 Nov 2026 07:58:08 +0000
Message-ID: <593480.patch.790466f37906@nixpkgs.nixlore.dev>
In-Reply-To: <593480@nixpkgs.nixlore.dev>
References: <593480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593480/commits/790466f3790650f99ea8035af5d8eb917754aa88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ea25d13e44c65353c205106e9651e61743418dc)
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 6618db4ec675..73760cad450f 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -101,7 +101,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "1.29.3";
+  version = "1.30.2";
 
   outputs = [
     "out"
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RN6li+7iN8rO5B3jMUT+wg8NGfx2TwsTupqM0kjzSwY=";
+    hash = "sha256-exlXazwzBTm367MS1qMWCKazE6yZKGdt2LWhDvWeVaU=";
   };
 
   postPatch = ''
@@ -137,7 +137,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-329E+0im6LRHiTf+PztCZ3+NLPpgemGVQVZz1aa2HF0=";
+  cargoHash = "sha256-ndc/gFMFHYHqZ2N+L/thrhnFRBb+o1Ik322oXAGehPg=";
 
   __structuredAttrs = true;
 

From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.29.1 -> 1.29.3
Date: Fri, 20 Nov 2026 17:23:42 +0000
Message-ID: <590930.patch.746d2a348644@nixpkgs.nixlore.dev>
In-Reply-To: <590930@nixpkgs.nixlore.dev>
References: <590930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590930/commits/746d2a348644a007634df1dddfa48a561188a52f
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 5d4536da3441..32abf0c1dbe9 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -100,7 +100,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "1.29.1";
+  version = "1.29.3";
 
   outputs = [
     "out"
@@ -113,7 +113,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ez/IEIz5ALLwbE5OiGDd1WgIftR6R3H//v2TdPOIdww=";
+    hash = "sha256-RN6li+7iN8rO5B3jMUT+wg8NGfx2TwsTupqM0kjzSwY=";
   };
 
   postPatch = ''
@@ -136,7 +136,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-6nqsXKe4L8mTW88+RgkoACTXPHRrHhzkTDjSr2s5CZk=";
+  cargoHash = "sha256-329E+0im6LRHiTf+PztCZ3+NLPpgemGVQVZz1aa2HF0=";
 
   __structuredAttrs = true;
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: 2.4.2 -> 2.4.4
Date: Fri, 11 Dec 2026 11:43:21 +0000
Message-ID: <600747.patch.748435552edc@nixpkgs.nixlore.dev>
In-Reply-To: <600747@nixpkgs.nixlore.dev>
References: <600747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600747/commits/748435552edc4596051fd3f4394b612ef6b68984
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index c2981072f98b..dc4ac07c2033 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -24,13 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.4.2";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-DGVkq/XEfHYqNtrn/oc4nGQA9Z4dk1iz7hF4EaHxfSo=";
+    sha256 = "sha256-jaAu0xVx+32UOczqWsI5LGny7P+7lIAtCCiWMe0Vd0Y=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -66,14 +66,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postInstall
     '';
 
-    outputHash = "sha256-v6Hy3fmbpArVJh0YLJZGKH65nXiWPMjUsu1nPKdHlQ8=";
+    outputHash = "sha256-/RygNjOd+O1dZsyuU/1zabcXoeDzgI9Eka1X0jjDEAw=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-HcJzF7YNcbfXzbPAVJmFgAiEQJkueGf++ExcH6KnwQU=";
+  cargoHash = "sha256-cztFbtAVDzFvDnlzyssv+Lf4QcVH+OwZypTz3ByXarg=";
 
   doCheck = false;
 

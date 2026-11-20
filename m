From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: 2.4.1 -> 2.4.2
Date: Fri, 20 Nov 2026 14:49:31 +0000
Message-ID: <590885.patch.a6b7176971c4@nixpkgs.nixlore.dev>
In-Reply-To: <590885@nixpkgs.nixlore.dev>
References: <590885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590885/commits/a6b7176971c41a6666e1ed564378bd5083dfd80d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index 6f7e6feb8fec..c2981072f98b 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -24,13 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-AJMzQJcLEdfQic6chV2CwNzCzSfnGJ1NWzEef+Y8nn8=";
+    sha256 = "sha256-DGVkq/XEfHYqNtrn/oc4nGQA9Z4dk1iz7hF4EaHxfSo=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-Pv9V4aAU+QoCjJZSNpokDn+xt1uzQE6JtxH41y7vNQc=";
+  cargoHash = "sha256-HcJzF7YNcbfXzbPAVJmFgAiEQJkueGf++ExcH6KnwQU=";
 
   doCheck = false;
 

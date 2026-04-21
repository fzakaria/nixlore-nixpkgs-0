From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_mikmatch: 1.3 -> 1.4
Date: Tue, 21 Apr 2026 20:11:35 +0000
Message-ID: <512178.patch.29d74d07807e@nixpkgs.nixlore.dev>
In-Reply-To: <512178@nixpkgs.nixlore.dev>
References: <512178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512178/commits/29d74d07807eb6aa3f9d0b8cadafca05ba2a01fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppx_mikmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
index 2af11e5a6b9d..c77a609606dd 100644
--- a/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_mikmatch/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ppx_mikmatch";
-  version = "1.3";
+  version = "1.4";
   src = fetchurl {
     name = "ppx_mikmatch-${finalAttrs.version}.tar.gz";
     url = "https://codeload.github.com/ahrefs/ppx_mikmatch/tar.gz/refs/tags/${finalAttrs.version}";
-    hash = "sha256-i97gSyutefbJbDZv/yjaeHfV1CU6j3RSaQ1oPjiz8hg=";
+    hash = "sha256-KrtE3vyHM/Az6xXrniw9zwiCiqxAVUoTVRRwGSwDczI=";
   };
 
   minimalOCamlVersion = "5.3";

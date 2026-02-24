From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flamelens: 0.3.1 -> 0.4.0
Date: Tue, 24 Feb 2026 16:51:52 +0000
Message-ID: <493710.patch.5379ceec9407@nixpkgs.nixlore.dev>
In-Reply-To: <493710@nixpkgs.nixlore.dev>
References: <493710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493710/commits/5379ceec9407c92009b6ced52e067a463309b637
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flamelens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flamelens/package.nix b/pkgs/by-name/fl/flamelens/package.nix
index aea1bd4d963b..a090637037aa 100644
--- a/pkgs/by-name/fl/flamelens/package.nix
+++ b/pkgs/by-name/fl/flamelens/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flamelens";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "YS-L";
     repo = "flamelens";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cvsBeV9pdgr8V+82Fw/XZS1Ljq/7ff4JYMHnNxqNvOM=";
+    hash = "sha256-b7lRMyeX/aL1ziSaLBUxChrwXeKNhcCShjGY6ANYqhY=";
   };
 
-  cargoHash = "sha256-FIIt8RwPaPrVG3D9FoMjR4L81NzUrKZsAeW2AJkBG1o=";
+  cargoHash = "sha256-QcEN83Cd92i0Ll+8uWSLREKk5i0STwhAKTCx48BiI6A=";
 
   meta = {
     description = "Interactive flamegraph viewer in the terminal";

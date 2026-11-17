From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embree: 4.4.1 -> 4.5.0
Date: Tue, 17 Nov 2026 21:48:39 +0000
Message-ID: <589645.patch.90edb26a43f3@nixpkgs.nixlore.dev>
In-Reply-To: <589645@nixpkgs.nixlore.dev>
References: <589645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589645/commits/90edb26a43f3a71edf9690699b6eaec5731fa64f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/embree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/embree/package.nix b/pkgs/by-name/em/embree/package.nix
index 7fe937c20fbe..e46084f28197 100644
--- a/pkgs/by-name/em/embree/package.nix
+++ b/pkgs/by-name/em/embree/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "embree";
-  version = "4.4.1";
+  version = "4.5.0";
 
   src = fetchFromGitHub {
     owner = "RenderKit";
     repo = "embree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZJItp33XUmaTk5s4AbM/uzWGxSdGh5scdZAZDBYy28M=";
+    hash = "sha256-lozz1eGWm6/XlMbHQRTyQtQ7abuxoU4qBmRj/4gkZsM=";
   };
 
   postPatch = ''

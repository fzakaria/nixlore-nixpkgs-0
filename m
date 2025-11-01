From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] empty-epsilon: fix serious-proton build by downgrading glm
Date: Sat, 01 Nov 2025 15:17:55 +0000
Message-ID: <457562.patch.9442012bcbe0@nixpkgs.nixlore.dev>
In-Reply-To: <457562@nixpkgs.nixlore.dev>
References: <457562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457562/commits/9442012bcbe070493ca9416cc418bbd327759a1a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empty-epsilon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
index 9cb8ec06c7ea..2eb7d5ad2697 100644
--- a/pkgs/by-name/em/empty-epsilon/package.nix
+++ b/pkgs/by-name/em/empty-epsilon/package.nix
@@ -7,7 +7,7 @@
   libX11,
   glew,
   python3,
-  glm,
+  glm_1_0_1,
   meshoptimizer,
   SDL2,
   ninja,
@@ -42,7 +42,7 @@ let
     buildInputs = [
       sfml
       libX11
-      glm
+      glm_1_0_1
       SDL2
     ];
 
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
     glew
     libX11
     python3
-    glm
+    glm_1_0_1
     SDL2
     ninja
   ];

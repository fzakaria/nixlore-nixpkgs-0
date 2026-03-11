From: "Diego Strebel" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] mlucas: change to tag
Date: Wed, 11 Mar 2026 10:08:11 +0000
Message-ID: <498793.patch.b86cb62ca2a0@nixpkgs.nixlore.dev>
In-Reply-To: <498793@nixpkgs.nixlore.dev>
References: <498793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498793/commits/b86cb62ca2a08ff436833c3e58f35998a9a1a0f3
X-GitHub-Login: ProHaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlucas/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ml/mlucas/package.nix b/pkgs/by-name/ml/mlucas/package.nix
index 4eeca3ea6eaf..7441f38c45a9 100644
--- a/pkgs/by-name/ml/mlucas/package.nix
+++ b/pkgs/by-name/ml/mlucas/package.nix
@@ -12,14 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlucas";
-  # A specific git commit is used because there are no official GitHub releases.
   version = "21.0.2";
 
   src = fetchFromGitHub {
     owner = "primesearch";
     repo = "Mlucas";
-    rev = "d082c2a00b42410d6d87605212c68be25f9f4d7d";
-    hash = "sha256-YD2Kt8SD5sxZH8Em8jDZ1qSfIhgLUklOdkORmVR588o=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AHzx7jfmBIzES9fJ9xhmRMD8NCucxhD2aEo8OYR25xs=";
   };
 
   enableParallelBuilding = true;

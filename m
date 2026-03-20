From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f3d: vtk_9_5 -> vtk_9_6
Date: Fri, 20 Mar 2026 15:59:38 +0000
Message-ID: <501661.patch.124777393443@nixpkgs.nixlore.dev>
In-Reply-To: <501661@nixpkgs.nixlore.dev>
References: <501661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501661/commits/1247773934439d0f8b7e4d4ef20d1f6fb312f5b3
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 600548ae87c1..b73f651e0629 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -9,7 +9,7 @@
   libxt,
   openusd,
   onetbb,
-  vtk,
+  vtk_9_6,
   autoPatchelfHook,
   python3Packages,
   opencascade-occt,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    vtk
+    vtk_9_6
     opencascade-occt
     assimp
     fontconfig

From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rayforge: 1.11.2 -> 1.13.2
Date: Thu, 12 Nov 2026 16:29:40 +0000
Message-ID: <587263.patch.d75f058b098b@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263/commits/d75f058b098bdb575a6c0e964f8111982e4a4d39
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/barebaric/rayforge/releases/tag/1.13.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ra/rayforge/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rayforge/package.nix b/pkgs/by-name/ra/rayforge/package.nix
index 208573b005ee..3101bf23ed4b 100644
--- a/pkgs/by-name/ra/rayforge/package.nix
+++ b/pkgs/by-name/ra/rayforge/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rayforge";
-  version = "1.11.2";
+  version = "1.13.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barebaric";
     repo = "rayforge";
     tag = finalAttrs.version;
-    hash = "sha256-7aWfU73PipmHkovCZEyBIK+CV3PAGGP/yKmTaYnDqrY=";
+    hash = "sha256-vfBlmDy+iG86N071dzsYcSff1GqlwSakxPwqDNH4ylI=";
   };
 
   # setuptools-git-versioning derives the version from a git repository, which
@@ -78,11 +78,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyserial
     pyvips
     pyyaml
+    raydriver
     raygeo
     ruida-pa
     scipy
     semver
     svgelements
+    threadpoolctl
     trimesh
     vtracer
     websockets

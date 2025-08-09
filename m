From: "kenny" <theozuang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.23.5 -> 0.23.6
Date: Sat, 09 Aug 2025 12:54:57 +0000
Message-ID: <432252.patch.5a0cc0a3f39a@nixpkgs.nixlore.dev>
In-Reply-To: <432252@nixpkgs.nixlore.dev>
References: <432252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432252/commits/5a0cc0a3f39aa6b350b0fd86bd0ed03a9b9025b9
X-GitHub-Login: 0x545a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.23.6-beta

Diff: https://github.com/FreeTubeApp/FreeTube/compare/v0.23.5-beta...v0.23.6-beta
---
 pkgs/by-name/fr/freetube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index 3daf94c56da4..997bc4b89a1d 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -20,13 +20,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.23.5";
+  version = "0.23.6";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
     tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-tVe//h20cTVgpHeo3IlfGfuAH+dM6H5MEfGny5Uhrjk=";
+    hash = "sha256-17cimm4mcfv32h3l07x0nfwkfd75qarxyn50m1gjk6z527jzhlk7";
   };
 
   # Darwin requires writable Electron dist

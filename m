From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxbox: 3.7.0 -> 3.8.0
Date: Thu, 05 Nov 2026 11:26:52 +0000
Message-ID: <583581.patch.973c7ee44078@nixpkgs.nixlore.dev>
In-Reply-To: <583581@nixpkgs.nixlore.dev>
References: <583581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583581/commits/973c7ee440786a819b19b613b0a74d92cd69a7a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
index af23c36facd0..4f927eff82c1 100644
--- a/pkgs/by-name/tu/tuxbox/package.nix
+++ b/pkgs/by-name/tu/tuxbox/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tuxbox";
-  version = "3.7.0";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AndyCappDev";
     repo = "tuxbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A4tGWIs31v1Gv7rKRIU3YNpNoHL3SdxbuR4XgvSRkNc=";
+    hash = "sha256-bgTe4qnUa+HB9m21xNLFsNc7VAhuESGCE0pjTigdEvc=";
   };
 
   build-system = [ python3Packages.setuptools ];

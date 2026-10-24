From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprland: 3.4.5 -> 3.4.6
Date: Sat, 24 Oct 2026 03:23:34 +0000
Message-ID: <578149.patch.4f67f5df2550@nixpkgs.nixlore.dev>
In-Reply-To: <578149@nixpkgs.nixlore.dev>
References: <578149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578149/commits/4f67f5df25502b3d9f5c283662aa92fb8284b974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index ea0dc57d7a88..d55cd255ebd5 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyprland";
-  version = "3.4.5";
+  version = "3.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "pyprland";
     tag = finalAttrs.version;
-    hash = "sha256-a6GxaBeTTHYhr3T3OBRMaovY8hih+DA1nPq5gbqj1Os=";
+    hash = "sha256-ORRoWD+XPPB1XQVNd3mXeuoznqu/3X780XwnFtneqGU=";
   };
 
   build-system = [ python3Packages.hatchling ];

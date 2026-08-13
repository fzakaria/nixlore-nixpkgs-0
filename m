From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freecad: 1.1.1 -> 1.1.3
Date: Thu, 13 Aug 2026 08:04:23 +0000
Message-ID: <552174.patch.70d9875ee16d@nixpkgs.nixlore.dev>
In-Reply-To: <552174@nixpkgs.nixlore.dev>
References: <552174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552174/commits/70d9875ee16df98afa38d35a7cce2734ee1e7315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70adbe787e16f2e0dad3f539db8bd4988c4c95b3)
---
 pkgs/by-name/fr/freecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 5b92344dd86a..4344c541dd0d 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -60,13 +60,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.1.1";
+    version = "1.1.3";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       tag = finalAttrs.version;
-      hash = "sha256-7/VEbs8YDM1Xwc819ab6av5fgRSIbbB6LeCM0V08vRU=";
+      hash = "sha256-RP68rd19wX4gDD5PuRQ1J4Z9Qmp5HpEg6sC94RRMEdI=";
       fetchSubmodules = true;
     };
 

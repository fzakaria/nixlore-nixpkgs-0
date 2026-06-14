From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics-thop: 2.0.19 -> 2.2.5
Date: Sun, 14 Jun 2026 10:43:17 +0000
Message-ID: <531611.patch.a3641aab2cff@nixpkgs.nixlore.dev>
In-Reply-To: <531611@nixpkgs.nixlore.dev>
References: <531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531611/commits/a3641aab2cffa849cb571134c320bc3646c8e772
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics-thop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics-thop/default.nix b/pkgs/development/python-modules/ultralytics-thop/default.nix
index 55d7601dedea..1e98fa5aaec8 100644
--- a/pkgs/development/python-modules/ultralytics-thop/default.nix
+++ b/pkgs/development/python-modules/ultralytics-thop/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "ultralytics-thop";
-  version = "2.0.19";
+  version = "2.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "thop";
     tag = "v${version}";
-    hash = "sha256-icBfJagsK2DabMC8xgWNT1o3EdDGL+U2UyIf/LfugYc=";
+    hash = "sha256-8ih6SNM6DASmvXI+0YFA7KnNF7fzAZX3Rong0dY/7NI=";
   };
 
   build-system = [ setuptools ];

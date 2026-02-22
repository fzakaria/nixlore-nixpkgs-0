From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmapi: 4.3.0 -> 5.0.0
Date: Sun, 22 Feb 2026 23:12:03 +0000
Message-ID: <493159.patch.e74d9b824dcf@nixpkgs.nixlore.dev>
In-Reply-To: <493159@nixpkgs.nixlore.dev>
References: <493159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493159/commits/e74d9b824dcf6f2aee00209ad5fb4e8ae4b9d793
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osmapi/default.nix b/pkgs/development/python-modules/osmapi/default.nix
index 017f5fb177e3..fd0c0bb15d6e 100644
--- a/pkgs/development/python-modules/osmapi/default.nix
+++ b/pkgs/development/python-modules/osmapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "osmapi";
-  version = "4.3.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metaodi";
     repo = "osmapi";
     tag = "v${version}";
-    hash = "sha256-m1D+UtoULOKQ5+f/LNN11grp7vks2qEHDP345wahvXY=";
+    hash = "sha256-eohhbKcTkgfM6IuQyeiASlCtrqUwb0aFXqUCkDyvsS0=";
   };
 
   build-system = [ setuptools ];

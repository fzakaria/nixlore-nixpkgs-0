From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stable-baselines3: 2.7.0 -> 2.7.1
Date: Fri, 05 Dec 2025 11:41:20 +0000
Message-ID: <468071.patch.b90dd59c9144@nixpkgs.nixlore.dev>
In-Reply-To: <468071@nixpkgs.nixlore.dev>
References: <468071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468071/commits/b90dd59c91447f4c95fdbe6a8130d4a576fe502d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/stable-baselines3/compare/v2.7.0...v2.7.1

Changelog: https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.7.1
---
 pkgs/development/python-modules/stable-baselines3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 05718c482729..c6a81f6be253 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "stable-baselines3";
-  version = "2.7.0";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "stable-baselines3";
     tag = "v${version}";
-    hash = "sha256-Ms2qoq1fokhUQ1/Wus786oYPT6C2lnHOZ+D7E7qUbjI=";
+    hash = "sha256-ucfdXyOYgevrKQ+RQbuoLjhGEvlzwH80yognMNbJlgQ=";
   };
 
   postPatch =

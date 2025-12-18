From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gymnasium: 1.2.2 -> 1.2.3
Date: Thu, 18 Dec 2025 16:52:41 +0000
Message-ID: <472105.patch.a576ab313876@nixpkgs.nixlore.dev>
In-Reply-To: <472105@nixpkgs.nixlore.dev>
References: <472105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472105/commits/a576ab313876fb3459cb27ac9066ed042c0e3807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/gymnasium/compare/v1.2.2...v1.2.3

Changelog: https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.2.3
---
 pkgs/development/python-modules/gymnasium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index 8f1e182d4347..77e936f2face 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "gymnasium";
-  version = "1.2.2";
+  version = "1.2.3";
 
   pyproject = true;
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     owner = "Farama-Foundation";
     repo = "gymnasium";
     tag = "v${version}";
-    hash = "sha256-GD/ZC6BRcsIiVrvTz3j2hg10tbJMfCou/ydUFbC2fc4=";
+    hash = "sha256-b712BPs7AS8UE8Zsu9GW/J6Vag9NB/x728MtQ5yrjbY=";
   };
 
   build-system = [ setuptools ];

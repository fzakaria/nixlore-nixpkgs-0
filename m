From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.aemet-opendata: 0.6.4 -> 0.6.5
Date: Thu, 03 Dec 2026 01:24:22 +0000
Message-ID: <596878.patch.714cff914372@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/714cff9143727eef83b92d80283816cd5acb442d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/AEMET-OpenData/compare/0.6.4...0.6.5

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.6.5
---
 pkgs/development/python-modules/aemet-opendata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 2ef3e4997a97..a6b7903c4cc5 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     tag = version;
-    hash = "sha256-xxpB5JFPkTwd7dxba9pXRvcont/i3wXBdJh5NfLnZTM=";
+    hash = "sha256-zLrvPoMPq6wYGzVPWn+z8FPMg+37cDWzY42U+XQC7O0=";
   };
 
   build-system = [ setuptools ];

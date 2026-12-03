From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.devialet: 1.5.7 -> 1.6.0
Date: Thu, 03 Dec 2026 01:24:49 +0000
Message-ID: <596878.patch.51b1b61650e9@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/51b1b61650e9eda2e84da40b1c145c21f0cd7a5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwestenberg/devialet/compare/v1.5.7...v1.6.0

Changelog: https://github.com/fwestenberg/devialet/releases/tag/v1.6.0
---
 pkgs/development/python-modules/devialet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devialet/default.nix b/pkgs/development/python-modules/devialet/default.nix
index c4e96fe3ed78..fbdf130e6e78 100644
--- a/pkgs/development/python-modules/devialet/default.nix
+++ b/pkgs/development/python-modules/devialet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "devialet";
-  version = "1.5.7";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fwestenberg";
     repo = "devialet";
     tag = "v${version}";
-    hash = "sha256-HmTiHa7DEmjARaYn7/OoGotnTirE7S7zXLK/TfHdEAg=";
+    hash = "sha256-5SOaVPSl3pmCV3t6687e+pjTrOrWV5RiOMW06WYDFaQ=";
   };
 
   build-system = [ setuptools ];

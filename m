From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.pysmarty2: 0.10.2 -> 0.10.3
Date: Sun, 14 Sep 2025 03:58:49 +0000
Message-ID: <442804.patch.7e3a9c44c25e@nixpkgs.nixlore.dev>
In-Reply-To: <442804@nixpkgs.nixlore.dev>
References: <442804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442804/commits/7e3a9c44c25e45d2c066ba42253a02e8584d21e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martinssipenko/pysmarty2/compare/v0.10.2...v0.10.3
---
 pkgs/development/python-modules/pysmarty2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmarty2/default.nix b/pkgs/development/python-modules/pysmarty2/default.nix
index 67efcfb109b6..765dcd9ee2aa 100644
--- a/pkgs/development/python-modules/pysmarty2/default.nix
+++ b/pkgs/development/python-modules/pysmarty2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pysmarty2";
-  version = "0.10.2";
+  version = "0.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martinssipenko";
     repo = "pysmarty2";
     tag = "v${version}";
-    hash = "sha256-vDm+ThPHb6O+CoBiRAVCA01O7yQqVLcmVb+Ca2JSljY=";
+    hash = "sha256-an66TysXGPfKq9bPozwLM3M9E2sq3CC1if/uc47Ns5w=";
   };
 
   build-system = [ setuptools ];

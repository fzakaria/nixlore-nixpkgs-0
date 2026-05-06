From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/73] python3Packages.prowlpy: 1.1.4 -> 1.1.5
Date: Wed, 06 May 2026 16:42:28 +0000
Message-ID: <517365.patch.2e036fc19ef0@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/2e036fc19ef0731875cab31b7d26ea605b896e3d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OMEGARAZER/prowlpy/compare/v1.1.4...v1.1.5

Changelog: https://github.com/OMEGARAZER/prowlpy/blob/v1.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/prowlpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index 3e9e378de2af..55a6e19b6797 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "prowlpy";
-  version = "1.1.4";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
     tag = "v${version}";
-    hash = "sha256-vtLj0Rxl8XM6JigM5kWQWiEaE8dDQ40zsZGRPfJ+aiY=";
+    hash = "sha256-psXq858y5wsDU5GqGOzVFmYBSZvfuYXzOTZ20mx8PMw=";
   };
 
   build-system = [ setuptools ];

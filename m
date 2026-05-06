From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/73] python3Packages.pyopensprinkler: 0.7.15 -> 0.7.17
Date: Wed, 06 May 2026 16:42:38 +0000
Message-ID: <517365.patch.a53eeef1df46@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/a53eeef1df46c208f2bbcd4769a24bf83095518a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinteo/py-opensprinkler/compare/0.7.15...0.7.17

Changelog: https://github.com/vinteo/py-opensprinkler/releases/tag/0.7.17
---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index 52872cc92cff..e94d337a50d5 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.15";
+  version = "0.7.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-OfC3YYP2GeoiJh+3Ti35dmjtjg4xpN7KXPy/5BA3pPs=";
+    hash = "sha256-5iGvC7S1DdowkT4MZCkI5toy1AKYiMITwy84VYwW/0U=";
   };
 
   build-system = [ setuptools ];

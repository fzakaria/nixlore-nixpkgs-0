From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.flake8: 7.4.1 -> 7.5.0
Date: Wed, 28 Oct 2026 22:40:35 +0000
Message-ID: <580266.patch.42cf74b777a9@nixpkgs.nixlore.dev>
In-Reply-To: <580266@nixpkgs.nixlore.dev>
References: <580266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580266/commits/42cf74b777a9551507c2256bd68f429b3158eae9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/flake8/compare/7.4.1...7.5.0

Changelog: https://github.com/PyCQA/flake8/blob/7.5.0/docs/source/release-notes/7.5.0.rst
---
 pkgs/development/python-modules/flake8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index 7d13f6f02d9f..cffdde3e9f54 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "flake8";
-  version = "7.4.1";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "flake8";
     tag = version;
-    hash = "sha256-r8Wx+fE8GjwONe4dJgGww6M2nPH6bAqXcXp834epAjQ=";
+    hash = "sha256-YrfzmVEvtr44qbrZ2oBcpPXhNexc+WNBwBVd8yjUDWw=";
   };
 
   build-system = [ setuptools ];

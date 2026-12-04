From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.2.0 -> 0.2.1
Date: Fri, 04 Dec 2026 11:11:44 +0000
Message-ID: <597465.patch.e27f382f8c6e@nixpkgs.nixlore.dev>
In-Reply-To: <597465@nixpkgs.nixlore.dev>
References: <597465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597465/commits/e27f382f8c6e99a019ef32ac1af551945f263acf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/v0.2.0...v0.2.1

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 28f1ba975741..4bc74835ebea 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-CCgXpiv85TtQcCcbzhlxJAf6xCts6LdpO+bDO9/vnI0=";
+    hash = "sha256-t4mTCJZny6FkG1Mz6lKJqJf95yhNq9u6BGSZX/679ls=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypalazzetti: 0.1.21 -> 0.1.22
Date: Fri, 13 Nov 2026 20:46:24 +0000
Message-ID: <587830.patch.1f22ed9c4465@nixpkgs.nixlore.dev>
In-Reply-To: <587830@nixpkgs.nixlore.dev>
References: <587830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587830/commits/1f22ed9c4465fd91c2132a9c15fa6681252a0c0f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/v0.1.21...v0.1.22

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.1.22/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 867e1790991a..c8e5eba0150c 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.1.21";
+  version = "0.1.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     tag = "v${version}";
-    hash = "sha256-kk/gc99vPFQbHiSs0YZDLRZnf+6VjbLp7itx9DG393c=";
+    hash = "sha256-0Hnk3jr9bgp65fzlfwLZMaR1bs1frozUz9Zniik/NcA=";
   };
 
   build-system = [ setuptools ];

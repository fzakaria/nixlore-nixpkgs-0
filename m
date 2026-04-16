From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyroute2: 0.9.5 -> 0.9.6
Date: Thu, 16 Apr 2026 15:58:24 +0000
Message-ID: <510642.patch.9f036a7bede4@nixpkgs.nixlore.dev>
In-Reply-To: <510642@nixpkgs.nixlore.dev>
References: <510642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510642/commits/9f036a7bede40d976f846415d382887d8a73faea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/svinota/pyroute2/compare/0.9.5...0.9.6

Changelog: https://github.com/svinota/pyroute2/blob/0.9.6/CHANGELOG.rst
---
 pkgs/development/python-modules/pyroute2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
index b2f3830d0b40..bf94708fc64b 100644
--- a/pkgs/development/python-modules/pyroute2/default.nix
+++ b/pkgs/development/python-modules/pyroute2/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pyroute2";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "svinota";
     repo = "pyroute2";
     tag = version;
-    hash = "sha256-KPXDXRQWonuTyy1SsvgO7jXjawiRj1XJ3zte5ZHanRw=";
+    hash = "sha256-ZseZQFiR+btDsR+ozcd8DBp0vsNTb6tIzaArQfOk7CI=";
   };
 
   build-system = [ setuptools ];

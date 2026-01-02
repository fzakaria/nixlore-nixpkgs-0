From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyairobotrest: 0.1.0 -> 0.2.0
Date: Fri, 02 Jan 2026 12:30:49 +0000
Message-ID: <476223.patch.a212e443d8b0@nixpkgs.nixlore.dev>
In-Reply-To: <476223@nixpkgs.nixlore.dev>
References: <476223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476223/commits/a212e443d8b003b67043ea2a98cc7233710ccd0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mettolen/pyairobotrest/compare/v0.1.0...v0.2.0

Changelog: https://github.com/mettolen/pyairobotrest/blob/v0.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyairobotrest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyairobotrest/default.nix b/pkgs/development/python-modules/pyairobotrest/default.nix
index d1bfd5b47cd7..cbd16f190162 100644
--- a/pkgs/development/python-modules/pyairobotrest/default.nix
+++ b/pkgs/development/python-modules/pyairobotrest/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyairobotrest";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyairobotrest";
     tag = "v${version}";
-    hash = "sha256-MqZV8+uwKLIbh0A/lYMB/9iPDl/8a4IAoYMdoxiIJqY=";
+    hash = "sha256-a0xsmknDe96cOBewhwVLy2Tw5sYffh8lZR4e+q6uGz4=";
   };
 
   build-system = [ setuptools ];

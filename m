From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyfritzhome: 0.6.18 -> 0.6.19
Date: Mon, 26 Jan 2026 13:01:09 +0000
Message-ID: <484001.patch.aca1822096cc@nixpkgs.nixlore.dev>
In-Reply-To: <484001@nixpkgs.nixlore.dev>
References: <484001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484001/commits/aca1822096ccb55c5b95efd7a291a94613a1cd0c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hthiery/python-fritzhome/compare/0.6.18...0.6.19

Changelog: https://github.com/hthiery/python-fritzhome/releases/tag/0.6.19
---
 pkgs/development/python-modules/pyfritzhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfritzhome/default.nix b/pkgs/development/python-modules/pyfritzhome/default.nix
index 8516ce84ed69..93bb621a8869 100644
--- a/pkgs/development/python-modules/pyfritzhome/default.nix
+++ b/pkgs/development/python-modules/pyfritzhome/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyfritzhome";
-  version = "0.6.18";
+  version = "0.6.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hthiery";
     repo = "python-fritzhome";
     tag = version;
-    hash = "sha256-tWWX3rUmESWOkiWU6Y8KIinbPUhBdolSHZ+5Rv2dnuY=";
+    hash = "sha256-UYRqGNEbbxw0jgbVoeE01t/vZCVgnDl1HJvHRUgSVBw=";
   };
 
   build-system = [ setuptools ];

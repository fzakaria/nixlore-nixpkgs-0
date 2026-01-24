From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyairobotrest: 0.2.0 -> 0.3.0
Date: Sat, 24 Jan 2026 10:09:09 +0000
Message-ID: <483313.patch.cf793309d1a8@nixpkgs.nixlore.dev>
In-Reply-To: <483313@nixpkgs.nixlore.dev>
References: <483313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483313/commits/cf793309d1a8b963264532a9b8243277691a44f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mettolen/pyairobotrest/compare/0.2.0...0.3.0

Changelog: https://github.com/mettolen/pyairobotrest/blob/0.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyairobotrest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyairobotrest/default.nix b/pkgs/development/python-modules/pyairobotrest/default.nix
index cbd16f190162..89802301ce90 100644
--- a/pkgs/development/python-modules/pyairobotrest/default.nix
+++ b/pkgs/development/python-modules/pyairobotrest/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyairobotrest";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyairobotrest";
-    tag = "v${version}";
-    hash = "sha256-a0xsmknDe96cOBewhwVLy2Tw5sYffh8lZR4e+q6uGz4=";
+    tag = version;
+    hash = "sha256-PYrxQgWlcF7a/gwbJLL1JFrM+5HM3nQco9Yzy3qV1HM=";
   };
 
   build-system = [ setuptools ];

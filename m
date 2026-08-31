From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysyncobj: 0.3.16 -> 0.3.17
Date: Mon, 31 Aug 2026 12:48:27 +0000
Message-ID: <558380.patch.414c6cca7425@nixpkgs.nixlore.dev>
In-Reply-To: <558380@nixpkgs.nixlore.dev>
References: <558380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558380/commits/414c6cca7425b63b14b56cecbe2820dc6f788ae8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bakwc/PySyncObj/compare/v0.3.16...v0.3.17

Changelog: https://github.com/bakwc/PySyncObj/releases/tag/v0.3.17
---
 pkgs/development/python-modules/pysyncobj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
index 2bf20a86b2ec..5e15bc1ec001 100644
--- a/pkgs/development/python-modules/pysyncobj/default.nix
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysyncobj";
-  version = "0.3.16";
+  version = "0.3.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bakwc";
     repo = "PySyncObj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/+vWvUe5oMdEJhqwmK89SE/P9zvpdhuB4qPTjgTR1kM=";
+    hash = "sha256-p4Jmyf/Y/pyHFn0lAACqaZCqXWdmmDMJwgyM5DDNJd4=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.pysigma-pipeline-sysmon: 2.0.0 -> 3.0.0
Date: Fri, 20 Nov 2026 13:52:06 +0000
Message-ID: <590869.patch.836b5592b720@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/836b5592b72087f4ca5b5a1a4f862b7f40d25416
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-pipeline-sysmon/compare/v2.0.0...v3.0.0

Changelog: https://github.com/SigmaHQ/pySigma-pipeline-sysmon/releases/tag/v3.0.0
---
 .../python-modules/pysigma-pipeline-sysmon/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix b/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
index 2e779a3eb19b..9cdae722ec9d 100644
--- a/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
+++ b/pkgs/development/python-modules/pysigma-pipeline-sysmon/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysigma-pipeline-sysmon";
-  version = "2.0.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-pipeline-sysmon";
     tag = "v${version}";
-    hash = "sha256-W0KNsawcJ1XmQ2Tmh+aD8EUL2LenCQUEUgx9shQhRDQ=";
+    hash = "sha256-yEehuQerF6xNILI6VvDNNd9CUPz2jEvzDJRb/XOmNUs=";
   };
 
   build-system = [ poetry-core ];

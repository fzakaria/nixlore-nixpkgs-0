From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pysigma-backend-splunk: 2.1.0 -> 3.0.1
Date: Fri, 20 Nov 2026 13:52:08 +0000
Message-ID: <590869.patch.ec0997bbb870@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/ec0997bbb870aaec49f6a42c2978f7d11f490dbe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-backend-splunk/compare/v2.1.0...v3.0.1

Changelog: https://github.com/SigmaHQ/pySigma-backend-splunk/releases/tag/v3.0.1
---
 .../python-modules/pysigma-backend-splunk/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
index 03da654c871d..a4c60e5e3b01 100644
--- a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-splunk";
-  version = "2.1.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-splunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OIW/ylN4QlguKnY2/yLICEu3Ix41lfXN5qil5dD+eTM=";
+    hash = "sha256-4nxFAlCU0GbyCnLRPWffP1kdXecmxVw71SLvOh0JuEw=";
   };
 
   build-system = [ poetry-core ];

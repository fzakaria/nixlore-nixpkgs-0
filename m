From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysigma-backend-splunk: 3.0.1 -> 3.1.0
Date: Tue, 08 Dec 2026 08:13:50 +0000
Message-ID: <599112.patch.2b881ecf72fe@nixpkgs.nixlore.dev>
In-Reply-To: <599112@nixpkgs.nixlore.dev>
References: <599112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599112/commits/2b881ecf72fee3376d92cf0cb9206eaed0b04afb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-backend-splunk/compare/v3.0.1...v3.1.0

Changelog: https://github.com/SigmaHQ/pySigma-backend-splunk/releases/tag/v3.1.0
---
 .../python-modules/pysigma-backend-splunk/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
index a4c60e5e3b01..a54b37766a14 100644
--- a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-backend-splunk";
-  version = "3.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-splunk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4nxFAlCU0GbyCnLRPWffP1kdXecmxVw71SLvOh0JuEw=";
+    hash = "sha256-9P07FtR8QkLUnS9aBehYvx+cBbmiz5kPyjbW70cbNeQ=";
   };
 
   build-system = [ poetry-core ];

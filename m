From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] python3Packages.solarlog-cli: 0.7.3 -> 0.7.4
Date: Tue, 08 Dec 2026 00:27:07 +0000
Message-ID: <599026.patch.89c20d997588@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/89c20d997588c3c9fa857a214fefa890f0357d3f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dontinelli/solarlog_cli/compare/v0.7.3...v0.7.4

Changelog: https://github.com/dontinelli/solarlog_cli/releases/tag/v0.7.4
---
 pkgs/development/python-modules/solarlog-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solarlog-cli/default.nix b/pkgs/development/python-modules/solarlog-cli/default.nix
index 15fe75508d20..d43f9681d6f6 100644
--- a/pkgs/development/python-modules/solarlog-cli/default.nix
+++ b/pkgs/development/python-modules/solarlog-cli/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "solarlog-cli";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "dontinelli";
     repo = "solarlog_cli";
     tag = "v${version}";
-    hash = "sha256-8dL1+Rxh1H5qhgveQqXDO4WErBfsqM9Ho2lvUyk/1ec=";
+    hash = "sha256-VOniS/1bWqhyzSZA2sE/UTFlnKpMzhHgf69dTwofy9g=";
   };
 
   build-system = [ hatchling ];

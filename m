From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.enturclient: 0.2.4 -> 0.3.0
Date: Thu, 14 May 2026 23:10:59 +0000
Message-ID: <520248.patch.8e43f83c940e@nixpkgs.nixlore.dev>
In-Reply-To: <520248@nixpkgs.nixlore.dev>
References: <520248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520248/commits/8e43f83c940efad92ffea752267e90ffabca0914
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hfurubotten/enturclient/compare/v0.2.4...v0.3.0
---
 pkgs/development/python-modules/enturclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enturclient/default.nix b/pkgs/development/python-modules/enturclient/default.nix
index 5bf3003274a3..dc477173d6ef 100644
--- a/pkgs/development/python-modules/enturclient/default.nix
+++ b/pkgs/development/python-modules/enturclient/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "enturclient";
-  version = "0.2.4";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hfurubotten";
     repo = "enturclient";
     rev = "v${version}";
-    hash = "sha256-Y2sBPikCAxumylP1LUy8XgjBRCWaNryn5XHSrRjJIIo=";
+    hash = "sha256-83ui1BYqiRr+IwaJeXNppMnOTQCF9uJD5Kus93CDsUA=";
   };
 
   build-system = [ poetry-core ];

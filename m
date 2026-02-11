From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.mwdblib: 4.6.0 -> 4.7.0
Date: Wed, 11 Feb 2026 16:18:34 +0000
Message-ID: <489455.patch.31ab109bca67@nixpkgs.nixlore.dev>
In-Reply-To: <489455@nixpkgs.nixlore.dev>
References: <489455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489455/commits/31ab109bca6748172c8449223580e25d5feffc02
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CERT-Polska/mwdblib/compare/v4.6.0...v4.7.0

Changelog: https://github.com/CERT-Polska/mwdblib/releases/tag/v4.7.0
---
 pkgs/development/python-modules/mwdblib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mwdblib/default.nix b/pkgs/development/python-modules/mwdblib/default.nix
index 11c002df24bf..da7cba96e7b2 100644
--- a/pkgs/development/python-modules/mwdblib/default.nix
+++ b/pkgs/development/python-modules/mwdblib/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "mwdblib";
-  version = "4.6.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "mwdblib";
     tag = "v${version}";
-    hash = "sha256-1oz//6rQiuV/WAv+6qs12ULPhB5nmf7ntcHSAKnRT8E=";
+    hash = "sha256-eP8q5G97vfe7eN3+/+UF7Qda5/xzwC/GRrTorucjEGo=";
   };
 
   build-system = [ setuptools ];

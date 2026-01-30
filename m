From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ihcsdk: 2.8.9 -> 2.8.10
Date: Fri, 30 Jan 2026 19:56:53 +0000
Message-ID: <485450.patch.6b39a7edb7da@nixpkgs.nixlore.dev>
In-Reply-To: <485450@nixpkgs.nixlore.dev>
References: <485450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485450/commits/6b39a7edb7daaf87d8623250f1abffcfccb87285
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dingusdk/PythonIhcSdk/compare/v2.8.9...v2.8.10

Changelog: https://github.com/dingusdk/PythonIhcSdk/releases/tag/v2.8.10
---
 pkgs/development/python-modules/ihcsdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihcsdk/default.nix b/pkgs/development/python-modules/ihcsdk/default.nix
index f9ff1090c99b..c3bbe36d7e3c 100644
--- a/pkgs/development/python-modules/ihcsdk/default.nix
+++ b/pkgs/development/python-modules/ihcsdk/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "ihcsdk";
-  version = "2.8.9";
+  version = "2.8.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dingusdk";
     repo = "PythonIhcSdk";
     tag = "v${version}";
-    hash = "sha256-WI9RjVR2KdLaqklGtIUJErV4pBfffXx3odu3hdoyLWc=";
+    hash = "sha256-mJHRnvG3bUd/KjGu55dZEx899blLT3WP0fTXCFHlRec=";
   };
 
   build-system = [ setuptools ];

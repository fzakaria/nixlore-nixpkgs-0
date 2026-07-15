From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jaraco-test: 5.6.0 -> 5.7.0
Date: Wed, 15 Jul 2026 20:27:22 +0000
Message-ID: <542346.patch.e9757ec2499c@nixpkgs.nixlore.dev>
In-Reply-To: <542346@nixpkgs.nixlore.dev>
References: <542346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542346/commits/e9757ec2499c12a57d955cdce50badd362259539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.test/compare/v5.6.0...v5.7.0

Changelog: https://github.com/jaraco/jaraco.test/blob/v5.7.0/NEWS.rst
---
 pkgs/development/python-modules/jaraco-test/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-test/default.nix b/pkgs/development/python-modules/jaraco-test/default.nix
index fb486648941d..106413aed18c 100644
--- a/pkgs/development/python-modules/jaraco-test/default.nix
+++ b/pkgs/development/python-modules/jaraco-test/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "jaraco-test";
-  version = "5.6.0";
+  version = "5.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.test";
     tag = "v${version}";
-    hash = "sha256-Ym0r92xCh+DNpFexqPlRVgcDGYNvnaJHEs5/RMaUr+s=";
+    hash = "sha256-c8N4Q4zNZolhJ9osBOaorWXNINnuA5PV0y5DHZISHaY=";
   };
 
   postPatch = ''

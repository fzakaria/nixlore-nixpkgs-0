From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.python-debian: 1.1.0 -> 1.1.1
Date: Mon, 07 Sep 2026 23:14:35 +0000
Message-ID: <561081.patch.a84b86ce1966@nixpkgs.nixlore.dev>
In-Reply-To: <561081@nixpkgs.nixlore.dev>
References: <561081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561081/commits/a84b86ce1966ea306f230adac5371812784e1c3c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://salsa.debian.org/python-debian-team/python-debian/-/compare/1.1.0...1.1.1

Changelog: https://salsa.debian.org/python-debian-team/python-debian/-/blob/master/debian/changelog
---
 pkgs/development/python-modules/python-debian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-debian/default.nix b/pkgs/development/python-modules/python-debian/default.nix
index c359e4631dfa..c0e10c740f8c 100644
--- a/pkgs/development/python-modules/python-debian/default.nix
+++ b/pkgs/development/python-modules/python-debian/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-debian";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "python-debian-team";
     repo = "python-debian";
     tag = finalAttrs.version;
-    hash = "sha256-v2b9xobxCrSz0tOEBo6awmQuTyykyJlsryPBMRU9EmM=";
+    hash = "sha256-K5i0zDZXeAgoAdblqp+f5QX9FIZYVpJ4wWk29hwVjfM=";
   };
 
   build-system = [
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  dependencies = [
+  optional-dependencies.encodings = [
     charset-normalizer
   ];
 

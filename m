From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python-jenkins: use setuptools_80
Date: Sat, 11 Jul 2026 08:44:33 +0000
Message-ID: <540677.patch.de93c251b14d@nixpkgs.nixlore.dev>
In-Reply-To: <540677@nixpkgs.nixlore.dev>
References: <540677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540677/commits/de93c251b14dd022f803f9935c804338a55a104d
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For jenkins-job-builder.
---
 pkgs/development/python-modules/python-jenkins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 85ee49cea231..f092ae222ee9 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -6,7 +6,7 @@
   mock,
   pbr,
   pyyaml,
-  setuptools,
+  setuptools_80,
   six,
   multi-key-dict,
   testscenarios,
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     pbr
     pyyaml
-    setuptools
+    setuptools_80
     six
     multi-key-dict
     requests

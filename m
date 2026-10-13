From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.15.4 -> 7.16.2
Date: Tue, 13 Oct 2026 16:27:35 +0000
Message-ID: <573651.patch.2e5b3306a617@nixpkgs.nixlore.dev>
In-Reply-To: <573651@nixpkgs.nixlore.dev>
References: <573651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573651/commits/2e5b3306a617ee678b0a4daff059d0d8933dec34
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.15.4...7.16.2

Changelog: https://github.com/coveragepy/coveragepy/blob/7.16.2/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 7d47a51c36da..8160275dbec2 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.15.4";
+  version = "7.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-0+J44gHiZsetHWvu7CxM0AwkFlUpCpqLiBkZacXiE2U=";
+    hash = "sha256-pHzFXSmCwb7QfT5yj4l2L2cgsX/BIlZHzr3yM14xN58=";
   };
 
   build-system = [ setuptools ];

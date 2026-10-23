From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.22.2 -> 0.22.3
Date: Fri, 23 Oct 2026 20:15:47 +0000
Message-ID: <578027.patch.2d07b0f89795@nixpkgs.nixlore.dev>
In-Reply-To: <578027@nixpkgs.nixlore.dev>
References: <578027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578027/commits/2d07b0f897959ef7bc99fcb4a7ffc9533dd1a383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/v0.22.2...v0.22.3

Changelog: https://github.com/tronikos/opower/releases/tag/v0.22.3
---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 906da3c45afe..2701c38e138e 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.22.2";
+  version = "0.22.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JqCKQSMzrShQkpkeNROm9oRVw4xuAZ83YmBSn6Nb00I=";
+    hash = "sha256-L33vLQh0zvQq2k46mzlLAYtZ4ntmOaOZkAu7+QEbY0E=";
   };
 
   build-system = [ setuptools ];

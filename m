From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rstcheck-core: 1.3.1 -> 1.3.2
Date: Mon, 24 Aug 2026 22:42:35 +0000
Message-ID: <556243.patch.0a225295f41c@nixpkgs.nixlore.dev>
In-Reply-To: <556243@nixpkgs.nixlore.dev>
References: <556243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556243/commits/0a225295f41ca3bbc63ac2c1927ab26cfcd77db7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rstcheck/rstcheck-core/compare/v1.3.1...v1.3.2

Changelog: https://github.com/rstcheck/rstcheck-core/blob/v1.3.2/CHANGELOG.md
---
 pkgs/development/python-modules/rstcheck-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rstcheck-core/default.nix b/pkgs/development/python-modules/rstcheck-core/default.nix
index 1a227ce9ad3f..9311321d7c3c 100644
--- a/pkgs/development/python-modules/rstcheck-core/default.nix
+++ b/pkgs/development/python-modules/rstcheck-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rstcheck-core";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rstcheck";
     repo = "rstcheck-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4NvaBG2LQqHJgDLcUpjVjknkc0unVyAM8d5Z8SlZ2jw=";
+    hash = "sha256-Tz6saJfGlP6h21Jckyw4LBgcRALwFvlV+z+cAis2j5s=";
   };
 
   build-system = [

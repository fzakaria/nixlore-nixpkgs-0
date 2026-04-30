From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mike: 2.1.3 -> 2.2.0
Date: Thu, 30 Apr 2026 20:31:44 +0000
Message-ID: <515166.patch.e38b669310e3@nixpkgs.nixlore.dev>
In-Reply-To: <515166@nixpkgs.nixlore.dev>
References: <515166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515166/commits/e38b669310e3293aa8e68a8da1f1e5ae5f002f62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jimporter/mike/compare/v2.1.3...v2.2.0

Changelog: https://github.com/jimporter/mike/blob/v2.2.0/CHANGES.md
(cherry picked from commit f373ef932b6a20004f05101a217c060a42860d5f)
---
 pkgs/development/python-modules/mike/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
index c334aef04cd8..d1d9b5ec3b60 100644
--- a/pkgs/development/python-modules/mike/default.nix
+++ b/pkgs/development/python-modules/mike/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "mike";
-  version = "2.1.3";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jimporter";
     repo = "mike";
     tag = "v${version}";
-    hash = "sha256-eGUkYcPTrXwsZPqyDgHJlEFXzhMnenoZsjeHVGO/9WU=";
+    hash = "sha256-+QFtInHma433XI4EcMTpFKZVdk+x2JREo73qM35G0pQ=";
   };
 
   build-system = [

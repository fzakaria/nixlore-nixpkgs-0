From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mike: 2.1.3 -> 2.2.0
Date: Sun, 08 Mar 2026 11:54:12 +0000
Message-ID: <497881.patch.f373ef932b6a@nixpkgs.nixlore.dev>
In-Reply-To: <497881@nixpkgs.nixlore.dev>
References: <497881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497881/commits/f373ef932b6a20004f05101a217c060a42860d5f
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jimporter/mike/compare/v2.1.3...v2.2.0

Changelog: https://github.com/jimporter/mike/blob/v2.2.0/CHANGES.md
---
 pkgs/development/python-modules/mike/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
index eb48339a27f0..c70a415d9d55 100644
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

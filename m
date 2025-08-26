From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iaqualink: 0.5.3 -> 0.6.0
Date: Tue, 26 Aug 2025 21:40:37 +0000
Message-ID: <437287.patch.72b5befda303@nixpkgs.nixlore.dev>
In-Reply-To: <437287@nixpkgs.nixlore.dev>
References: <437287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437287/commits/72b5befda30353afddf73f8367b7a71b01f4da99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flz/iaqualink-py/compare/v0.5.3...v0.6.0

Changelog: https://github.com/flz/iaqualink-py/releases/tag/vv0.6.0
---
 pkgs/development/python-modules/iaqualink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iaqualink/default.nix b/pkgs/development/python-modules/iaqualink/default.nix
index 93619ea1a540..b746301ac122 100644
--- a/pkgs/development/python-modules/iaqualink/default.nix
+++ b/pkgs/development/python-modules/iaqualink/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "iaqualink";
-  version = "0.5.3";
+  version = "0.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "flz";
     repo = "iaqualink-py";
     tag = "v${version}";
-    hash = "sha256-2DqZJlsbDWo9fxIDg5P0CvZs8AuAh8XrhNiwIvuRm80=";
+    hash = "sha256-s/ZhcbTaCvn7ei1O4+P4fKPojitl+4gsatc9PZx+W2g=";
   };
 
   build-system = [

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.surepy: 0.9.0 -> 0.10.0
Date: Sun, 18 Oct 2026 10:53:16 +0000
Message-ID: <575565.patch.4da896ae0d87@nixpkgs.nixlore.dev>
In-Reply-To: <575565@nixpkgs.nixlore.dev>
References: <575565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575565/commits/4da896ae0d873712be3e75c0372772a090bc306f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benleb/surepy/compare/v0.9.0...v0.10.0

Changelog: https://github.com/benleb/surepy/releases/tag/v0.10.0
---
 pkgs/development/python-modules/surepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/surepy/default.nix b/pkgs/development/python-modules/surepy/default.nix
index 75d32713da4c..1f1ecbddea89 100644
--- a/pkgs/development/python-modules/surepy/default.nix
+++ b/pkgs/development/python-modules/surepy/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "surepy";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benleb";
     repo = "surepy";
     tag = "v${version}";
-    hash = "sha256-ETgpXSUUsV1xoZjdnL2bzn4HwDjKC2t13yXwf28OBqI=";
+    hash = "sha256-b93SqZr+9VKYHoFxkutZ01LsuvtGiDO5FrHIrZvho94=";
   };
 
   pythonRelaxDeps = [

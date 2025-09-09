From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.eternalegypt: 0.0.16 -> 0.0.17
Date: Tue, 09 Sep 2025 17:41:18 +0000
Message-ID: <441528.patch.eed9d67bd1fe@nixpkgs.nixlore.dev>
In-Reply-To: <441528@nixpkgs.nixlore.dev>
References: <441528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441528/commits/eed9d67bd1fe058bd0264c6969a164a4d22394df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amelchio/eternalegypt/compare/v0.0.16...v0.0.17

Changelog: https://github.com/amelchio/eternalegypt/releases/tag/v0.0.17
---
 pkgs/development/python-modules/eternalegypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eternalegypt/default.nix b/pkgs/development/python-modules/eternalegypt/default.nix
index e1e103482e62..8a280a5f0768 100644
--- a/pkgs/development/python-modules/eternalegypt/default.nix
+++ b/pkgs/development/python-modules/eternalegypt/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "eternalegypt";
-  version = "0.0.16";
+  version = "0.0.17";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "amelchio";
     repo = "eternalegypt";
     tag = "v${version}";
-    hash = "sha256-ubKepd3yBaoYrIUe5WCt1zd4CjvU7SeftOR+2cBaEf0=";
+    hash = "sha256-Qb8s8jU5yn7BIXVIV5cjwE0OnZOWEK8dzTmQDJM22rE=";
   };
 
   propagatedBuildInputs = [

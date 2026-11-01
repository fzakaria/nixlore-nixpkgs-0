From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-arango: 8.3.6 -> 8.3.7
Date: Sun, 01 Nov 2026 19:23:31 +0000
Message-ID: <581891.patch.f8229e6a1cc8@nixpkgs.nixlore.dev>
In-Reply-To: <581891@nixpkgs.nixlore.dev>
References: <581891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581891/commits/f8229e6a1cc885f04e16db14f040411df0cf7273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-arango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
index 2580129c717b..64b49b42f3d6 100644
--- a/pkgs/development/python-modules/python-arango/default.nix
+++ b/pkgs/development/python-modules/python-arango/default.nix
@@ -31,14 +31,14 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "python-arango";
-  version = "8.3.6";
+  version = "8.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arangodb";
     repo = "python-arango";
     tag = finalAttrs.version;
-    hash = "sha256-UefxRfHVFin9IO/FNeXYWBa0L0CpifLLE9u/2XCjZXY=";
+    hash = "sha256-NW4z5ozA6MbKzbMcNb8dK/7vSmJTrJZlIE7sMg59nrU=";
   };
 
   build-system = [

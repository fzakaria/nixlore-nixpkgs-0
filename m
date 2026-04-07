From: "Twig" <git@beaver.mom>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.davey: clean up review changes
Date: Tue, 07 Apr 2026 16:17:09 +0000
Message-ID: <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
In-Reply-To: <507646@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646/commits/004b9fc66349c39631ee1707d9f6cabe483ff19f
X-GitHub-Login: JustTemmie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/davey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
index f940bc0384eb..2d79ff80d2fc 100644
--- a/pkgs/development/python-modules/davey/default.nix
+++ b/pkgs/development/python-modules/davey/default.nix
@@ -9,6 +9,8 @@
 buildPythonPackage (finalAttrs: {
   pname = "davey";
   version = "0.1.5";
+  pyproject = true;
+
 
   src = fetchFromGitHub {
     owner = "Snazzah";
@@ -28,8 +30,6 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
-  format = "pyproject";
-
   maturinBuildFlags = [
     "--manifest-path"
     "davey-python/Cargo.toml"

From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.semchunk: 4.0.0 -> 4.1.0
Date: Mon, 22 Jun 2026 09:52:58 +0000
Message-ID: <534195.patch.28c1cf7691db@nixpkgs.nixlore.dev>
In-Reply-To: <534195@nixpkgs.nixlore.dev>
References: <534195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534195/commits/28c1cf7691dbf97f0110ad4639698871e25cabde
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semchunk/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
index ea7bcd6cb0b5..af5ea515f458 100644
--- a/pkgs/development/python-modules/semchunk/default.nix
+++ b/pkgs/development/python-modules/semchunk/default.nix
@@ -3,20 +3,19 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  mpire,
   tqdm,
 }:
 
 buildPythonPackage rec {
   pname = "semchunk";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "isaacus-dev";
     repo = "semchunk";
     tag = "v${version}";
-    hash = "sha256-8bceOMMnQ4JsbX7zU5zAoyP8esTm83m/a3VwwnUzCAA=";
+    hash = "sha256-jQQNb5E/EarsN9OwlF6l8huX06kM2EChfUYW+MM5uxA=";
   };
 
   build-system = [
@@ -24,7 +23,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    mpire
     tqdm
   ];
 

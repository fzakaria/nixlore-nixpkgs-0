From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imagecodecs: 2026.3.6 -> 2026.6.26
Date: Thu, 19 Nov 2026 12:58:47 +0000
Message-ID: <590452.patch.a23aa227e758@nixpkgs.nixlore.dev>
In-Reply-To: <590452@nixpkgs.nixlore.dev>
References: <590452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590452/commits/a23aa227e7589a90206136cdc80dab6bc925d36d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7142a2a31d9ee9d87f3d768c769fc8c00deb980d)
---
 pkgs/development/python-modules/imagecodecs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imagecodecs/default.nix b/pkgs/development/python-modules/imagecodecs/default.nix
index f40a7a1e321a..e07a06619ef2 100644
--- a/pkgs/development/python-modules/imagecodecs/default.nix
+++ b/pkgs/development/python-modules/imagecodecs/default.nix
@@ -29,7 +29,7 @@
 }:
 
 let
-  version = "2026.3.6";
+  version = "2026.6.26";
 in
 buildPythonPackage rec {
   pname = "imagecodecs";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "cgohlke";
     repo = "imagecodecs";
     tag = "v${version}";
-    hash = "sha256-UOyhTzejLJ1HnwHtvFe9Mo8nxOkLNANnJL2z/SSRjXs=";
+    hash = "sha256-0o4zSf1iCzxph9tQ+b2nShaRWeCBuszf/r85Zg1BGTY=";
   };
 
   build-system = [

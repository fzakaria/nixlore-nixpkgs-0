From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev21
Date: Sat, 07 Nov 2026 23:43:57 +0000
Message-ID: <584744.patch.af473a807b4d@nixpkgs.nixlore.dev>
In-Reply-To: <584744@nixpkgs.nixlore.dev>
References: <584744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584744/commits/af473a807b4d037fea30eb305c27122997f73b03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index f1aeef43c62c..b58709c969e3 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -20,7 +20,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.9.dev15";
+  version = "1.9.dev21";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-WipYAiJIziz5OVtWBoUYXkdzxFKinrCuhmLWdhEzbNM=";
+    hash = "sha256-MOtvpEV3wXYUfeXq5WplUK03fiLbhEdjGsKtYenOmUU=";
   };
 
   # The kissat source archive is not included in the repo and pysat attempts to

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev25
Date: Mon, 30 Nov 2026 23:15:35 +0000
Message-ID: <595845.patch.f39125cafc6b@nixpkgs.nixlore.dev>
In-Reply-To: <595845@nixpkgs.nixlore.dev>
References: <595845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595845/commits/f39125cafc6babc5152a49b812e3483735cc03d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index f1aeef43c62c..1df5e81c9776 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -20,7 +20,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "python-sat";
-  version = "1.9.dev15";
+  version = "1.9.dev25";
   pyproject = true;
 
   build-system = [ setuptools ];
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "python_sat";
-    hash = "sha256-WipYAiJIziz5OVtWBoUYXkdzxFKinrCuhmLWdhEzbNM=";
+    hash = "sha256-J0NQB3IkB4wGP4c6EHNvEZ5kc/jDC7JoebgXGbKdPak=";
   };
 
   # The kissat source archive is not included in the repo and pysat attempts to

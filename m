From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evdev: 1.9.3 -> 2.0.0
Date: Sun, 23 Aug 2026 14:53:21 +0000
Message-ID: <555764.patch.5d59a95941b4@nixpkgs.nixlore.dev>
In-Reply-To: <555764@nixpkgs.nixlore.dev>
References: <555764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555764/commits/5d59a95941b41beb7bbd480f9ef16f2964efc07e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evdev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evdev/default.nix b/pkgs/development/python-modules/evdev/default.nix
index d88b2ba733bc..cba682387c46 100644
--- a/pkgs/development/python-modules/evdev/default.nix
+++ b/pkgs/development/python-modules/evdev/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evdev";
-  version = "1.9.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-LBQOAayEN3WPoj/lyHE5dBJGH0LUIaogJB3I/oz8y8k=";
+    hash = "sha256-RC+z9MjfyeYekBEzw1YiDALWY+yo80ci4M7N1jfrpQQ=";
   };
 
   patchPhase = ''

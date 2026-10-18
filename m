From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterhub: 6.0.1 -> 6.1.0
Date: Sun, 18 Oct 2026 11:21:51 +0000
Message-ID: <575574.patch.2c03bda105e9@nixpkgs.nixlore.dev>
In-Reply-To: <575574@nixpkgs.nixlore.dev>
References: <575574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575574/commits/2c03bda105e976fe5ed3c1a19b2c355426bf4eda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterhub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
index 823406ff876c..13f0e3acbf53 100644
--- a/pkgs/development/python-modules/jupyterhub/default.nix
+++ b/pkgs/development/python-modules/jupyterhub/default.nix
@@ -53,7 +53,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterhub";
-  version = "6.0.1";
+  version = "6.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -61,12 +61,12 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterhub";
     repo = "jupyterhub";
     tag = finalAttrs.version;
-    hash = "sha256-/TBlaruXeMbi8fK9mQ0QHeckwt6i1eKNufP4iauXvXM=";
+    hash = "sha256-ffcbBwmK2u0O7UCseoDKMb598KD6edIFwjXnJTku2+4=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-BDyS0/mTgavH/6QlqPGkllSki5c2eUwoGbV7CyMKL5U=";
+    hash = "sha256-eGNa8Dri6UhzdRewbud8SOjc7MvmfbW0nUW4CTBGczY=";
   };
 
   postPatch = ''

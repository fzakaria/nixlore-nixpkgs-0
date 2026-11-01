From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.earth2studio: 0.19.0 -> 0.20.0
Date: Sun, 01 Nov 2026 11:10:31 +0000
Message-ID: <581709.patch.908b0f0d7fe1@nixpkgs.nixlore.dev>
In-Reply-To: <581709@nixpkgs.nixlore.dev>
References: <581709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581709/commits/908b0f0d7fe1b952a5e397ee6a1d60e8b445593f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/earth2studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/earth2studio/default.nix b/pkgs/development/python-modules/earth2studio/default.nix
index 4fdb4bf14d2d..51166b71c872 100644
--- a/pkgs/development/python-modules/earth2studio/default.nix
+++ b/pkgs/development/python-modules/earth2studio/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "earth2studio";
-  version = "0.19.0";
+  version = "0.20.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "earth2studio";
     tag = finalAttrs.version;
-    hash = "sha256-10Q0d86pmQGlDSXFpYpson4k38HWSPz913BggkhRfa0=";
+    hash = "sha256-cNnQgs2DHTAmGBzgcktxRpW2lpe8Xe4A/68tThXHwMw=";
   };
 
   postPatch =

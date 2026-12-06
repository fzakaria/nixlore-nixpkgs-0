From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: 4.2.16 -> 4.2.18
Date: Sun, 06 Dec 2026 20:01:23 +0000
Message-ID: <598430.patch.0ddf79702829@nixpkgs.nixlore.dev>
In-Reply-To: <598430@nixpkgs.nixlore.dev>
References: <598430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598430/commits/0ddf797028298dfd34888abe3cd2089de8d07aaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b64e023113acb215debf725563591ff4437d45f)
---
 pkgs/development/python-modules/pipdeptree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index c5c3cd9d2f5a..6482fb248284 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -26,19 +26,19 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "4.2.16";
+  version = "4.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-MrIhETMECoo1P7v/8KUwgHDq8Apcp3QMWtv6AreK2KE=";
+    hash = "sha256-0q1Qr6glfLrWNMCLTA9hn6vMSKDzcnKSKkRUaWqC7Yg=";
   };
 
   cargoDeps = rustPackages.rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-LrhB2L75y/Ejz3TW6++PelMrVWigvV4XAU8ItAE+xQs=";
+    hash = "sha256-nujj5j3hNf9B1w4w4iRWVR1D7PFOmRUIJKxHLGZeaH4=";
   };
 
   postPatch = ''

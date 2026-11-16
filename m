From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lln-libparse: 0-unstable-2025-08-30 -> 0-unstable-2026-11-03
Date: Mon, 16 Nov 2026 12:39:46 +0000
Message-ID: <588993.patch.668f703876a1@nixpkgs.nixlore.dev>
In-Reply-To: <588993@nixpkgs.nixlore.dev>
References: <588993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588993/commits/668f703876a1c79f1b3c430f88e85a497f7db06f
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lln-libparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lln-libparse/package.nix b/pkgs/development/python-modules/lln-libparse/package.nix
index 8574c56adfa0..e270af447fde 100644
--- a/pkgs/development/python-modules/lln-libparse/package.nix
+++ b/pkgs/development/python-modules/lln-libparse/package.nix
@@ -10,15 +10,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lln-libparse";
-  version = "0-unstable-2025-08-30";
+  version = "0-unstable-2026-11-03";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "librelane";
     repo = "libparse-python";
-    rev = "ff5b26da3d66affb60696fd6c4af7f8726729c8c";
+    rev = "217cf61bca05dcbb3c1438e29acbc4a16611caf7";
     fetchSubmodules = true;
-    hash = "sha256-H2UHh5RbxJ65yTbLybCEanl5qA4o0e/0rAQKmIhvXeQ=";
+    hash = "sha256-99GSEDj7+dw2O/PFgidVpeRXNlDeAPiXRX3ChweoRS8=";
   };
 
   postPatch = ''

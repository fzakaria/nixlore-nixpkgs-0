From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.meson-python: remove unused arguments
Date: Fri, 23 Oct 2026 22:59:07 +0000
Message-ID: <578080.patch.5174618d10fc@nixpkgs.nixlore.dev>
In-Reply-To: <578080@nixpkgs.nixlore.dev>
References: <578080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578080/commits/5174618d10fc5bcf02049faa19944ee595d7289d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meson-python/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 1695fb53ed6c..412024f72797 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
 
   # build-system, dependencies
   meson,

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plover_4: fix build
Date: Mon, 24 Aug 2026 09:03:54 +0000
Message-ID: <555991.patch.8aae25c564e0@nixpkgs.nixlore.dev>
In-Reply-To: <555991@nixpkgs.nixlore.dev>
References: <555991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555991/commits/8aae25c564e006a667c27cf11ad3c7588de366c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4e153fe10094e83c21c193d69d0b04c3dc83e83)
---
 pkgs/development/python-modules/plover/4.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
index 50a262bf043c..86795db265e2 100644
--- a/pkgs/development/python-modules/plover/4.nix
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -15,6 +15,7 @@
   plover-stroke,
   rtf-tokenize,
   setuptools,
+  standard-pkg-resources,
   wcwidth,
   wheel,
   xlib,
@@ -42,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [
     babel
     setuptools
+    standard-pkg-resources
     pyqt5
     wheel
   ];
@@ -53,6 +55,7 @@ buildPythonPackage (finalAttrs: {
     plover-stroke
     rtf-tokenize
     setuptools
+    standard-pkg-resources
     wcwidth
     xlib
   ];

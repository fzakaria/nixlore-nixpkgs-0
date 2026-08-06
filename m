From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plover_4: fix build
Date: Thu, 06 Aug 2026 22:59:27 +0000
Message-ID: <550030.patch.a4e153fe1009@nixpkgs.nixlore.dev>
In-Reply-To: <550030@nixpkgs.nixlore.dev>
References: <550030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550030/commits/a4e153fe10094e83c21c193d69d0b04c3dc83e83
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover/4.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
index 2abee7903a86..f70bd0922125 100644
--- a/pkgs/development/python-modules/plover/4.nix
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -15,6 +15,7 @@
   plover-stroke,
   rtf-tokenize,
   setuptools,
+  standard-pkg-resources,
   wcwidth,
   wheel,
   python-xlib,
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
     python-xlib
   ];

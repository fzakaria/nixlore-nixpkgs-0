From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.jax: 0.12.0 -> 0.12.0.1
Date: Tue, 20 Oct 2026 14:29:52 +0000
Message-ID: <576430.patch.6e8918521554@nixpkgs.nixlore.dev>
In-Reply-To: <576430@nixpkgs.nixlore.dev>
References: <576430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576430/commits/6e891852155424e94c9355db5e48d744858acb91
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jax/compare/jax-v0.12.0...jax-v0.12.0.1

Changelog: https://docs.jax.dev/en/latest/changelog.html

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../jax-cuda12-pjrt/default.nix               |  4 ++--
 .../jax-cuda12-plugin/default.nix             | 12 +++++------
 .../jax-cuda13-pjrt/default.nix               |  4 ++--
 .../jax-cuda13-plugin/default.nix             | 12 +++++------
 .../python-modules/jax/default.nix            |  4 ++--
 .../development/python-modules/jaxlib/bin.nix | 20 +++++++++----------
 6 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
index fd0768ea086d..affa3461f26a 100644
--- a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-jjL7niUJa//ooWU6oeSy1arjgj8kCGkrU4NHJ+9gDNw=";
+      hash = "sha256-XsKOBhmNCUAxw3WQtOp1OujN5IeatLYLr0Dw3/tnMoY=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-20afsx+TzZtKwW9n3Twp3MVrJmhStdVMJ9Em4B0wgtw=";
+      hash = "sha256-5qpsWMVCDBvaItsxovbFwdCmbLcB7rcx/q5E/vGXcXw=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
index 0bf29b669d22..a2cbc8d9b506 100644
--- a/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda12-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-ghwVCSbBzq+HfJewGnzILdpZaL1DIL6YaUZ1ZDy3kEs=";
-        cp313 = "sha256-+lPe9BMultb3yOm/26xvuKjVwbGHLYqxXyRIz8tni08=";
-        cp314 = "sha256-wigCQrzUAlIXVlyq+2SOZZLXcrNPPGGKY8PJc29dC0E=";
+        cp312 = "sha256-YdxnqDQa1qC7WWMTB5FFga0WBV9sVjWit+V9//t35GY=";
+        cp313 = "sha256-Vn3g7Q5wiq6vmIULqGmxVtkbIBRRlosGvu/DMdpJMp8=";
+        cp314 = "sha256-29SW/86v1w3lRyZciw/vbjsJU/WbQKYr3qJMZxUm4Qk=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-K8u30aO5fzDDFrKMBNGNTPV5LjjqmDr6jUK6kL56vCw=";
-        cp313 = "sha256-GATlIWJIcfluD7r66N2wh25D/OfABbT6OrW6JGPRkvM=";
-        cp314 = "sha256-NiATZRiKE+tsT+UU+OA+pW3OzKICmerABr9edUwyjaE=";
+        cp312 = "sha256-qIHb70FjEPUC6sY3ZU+and5/5LMZ3lehg4dfiG3WKsc=";
+        cp313 = "sha256-4pwRBYRMHaWajYHApfF9lNKFJIF7QOHJITwEUAbZThc=";
+        cp314 = "sha256-5q/fhhyOuwAiYWYAXD2VaO4GM0npGnR+1gCyxEBb1Sc=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
index fb93dbff924a..30b3b301e1b2 100644
--- a/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-pjrt/default.nix
@@ -17,11 +17,11 @@ let
   platforms = {
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
-      hash = "sha256-ctxc8bTaplHLmOjrAFqCwgMBtBjCaRlk6IQoDuL5prQ=";
+      hash = "sha256-WJm7YXftqG6lMq+5omeU8r3QSWb2oB+QKCZrFsK2z5A=";
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
-      hash = "sha256-v5yjJthtTD1Yj41R8RcTtdkJ+OrSPtrYgCLc8j3nAxI=";
+      hash = "sha256-QHWNBC34wGmRtqGoAWtW6c77HtTGd8BiElw+txw9q5c=";
     };
   };
   currentPlatform = platforms.${stdenv.hostPlatform.system};
diff --git a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
index ce096f22f05c..59be239c33fc 100644
--- a/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
+++ b/pkgs/development/python-modules/jax-cuda13-plugin/default.nix
@@ -19,17 +19,17 @@ let
     x86_64-linux = {
       name = "manylinux_2_27_x86_64";
       hashes = {
-        cp312 = "sha256-P63JugkUdj9V7/b9OKlqP0IRu2arx045cy71Wgg/mlw=";
-        cp313 = "sha256-nVgTuHFZBTtcZjxuSrpFoUUk9b5a7Ahl9YYK/IxwkOQ=";
-        cp314 = "sha256-CN5QpSp4tIJBCkdzHKJWUGH+ThL3DzYpPKYyNgGFqGs=";
+        cp312 = "sha256-YCj68XnnqnzGQQDtPHx7GxE0b1qgXV6eM+j+YMUon6E=";
+        cp313 = "sha256-SBcsMa7srjEhwFYbVNm4otDHVUk1l5jc7/PluevPdN8=";
+        cp314 = "sha256-FrfbYs0i21END/Uv268dOxSQic/2oZPRldkinY6xQ3k=";
       };
     };
     aarch64-linux = {
       name = "manylinux_2_27_aarch64";
       hashes = {
-        cp312 = "sha256-88FVeXNEF6v8izQJpSMnNcG2aJl/3Eolb5sECa6iOVc=";
-        cp313 = "sha256-p7poqpgWTqg/SSmKtO7N+DeKMfQDdSMOTqnJHwp1En8=";
-        cp314 = "sha256-/Q4hsNvYkMX5bVR4ZmRHOwAsXgIxB1E7Fh9Oi+CcnUQ=";
+        cp312 = "sha256-CH8TMc1asn3NQwO61xKe+vfx3u2DDVZLjQXX7+yUbWE=";
+        cp313 = "sha256-hGeGn/1kvpd7DzwiuY/B+NYBl3Z8ZI9qLHv7/1ZIlK4=";
+        cp314 = "sha256-in5K+eDFVwsue9VCOva2hm26pxndlR0kF7lIBvfJFCs=";
       };
     };
   };
diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index ce41f656debe..21d858d6fd2b 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -44,7 +44,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "jax";
-  version = "0.12.0";
+  version = "0.12.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     repo = "jax";
     # google/jax contains tags for jax and jaxlib. Only use jax tags!
     tag = "jax-v${finalAttrs.version}";
-    hash = "sha256-vFXux6ihfcT79GynG5UD74ahufT6Gm7dXxIcfvf65Ws=";
+    hash = "sha256-um7ZO79sZCVFW0Ci4igjabBXildH698V1mCKpIBUVe8=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 6ba01a87edee..0377e9b5fd66 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  version = "0.12.0";
+  version = "0.12.0.1";
   inherit (python) pythonVersion;
 
   # As of 2023-06-06, google/jax upstream is no longer publishing CPU-only wheels to their GCS bucket. Instead the
@@ -47,49 +47,49 @@ let
       "3.12-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp312";
-        hash = "sha256-1BlyTNWtDakz7FawhqBN8oUB+9e5mBbvQr4TNXhbUTQ=";
+        hash = "sha256-eDGOmseckpcvgcdwkPVXvbSlpJghdRxu4/apxmqUiEI=";
       };
       "3.12-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp312";
-        hash = "sha256-antw0NqMXLAvy7vukFeaKBT5kKWzaYieBbnY+ZJHD8Q=";
+        hash = "sha256-QIEiAcO81MsQS4j3H1j+xMvQwyupDlySs/qPQIGfZ3Q=";
       };
       "3.12-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp312";
-        hash = "sha256-0ACCZ6pUL9yz07tPlao/spve+/8YoGk5Oi4+ZJRueg0=";
+        hash = "sha256-2yzIWE19DRZik+8kdbcmmIoQ9vm1qOO443EkFeVXA4A=";
       };
 
       "3.13-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp313";
-        hash = "sha256-WV5kLv6Cd6HLDazdCxUjVKMtxUaIsURtqh1LQuS4qPA=";
+        hash = "sha256-/cVpmbppC9kV9wKWEyaYSOqvhdIx7Iq8RmENO4QMGJw=";
       };
       "3.13-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp313";
-        hash = "sha256-TJEW/4c+I9DqeTudj4GUNetgngm4q1rWMHbcmF99qZw=";
+        hash = "sha256-yN4crTgnExFPZX9AY4PtxT7p/aRnnbTisJ0d/v4cTkU=";
       };
       "3.13-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp313";
-        hash = "sha256-JftG2JJ34IAo253LVCsuLoN3yzh/pXRXxY+I+4rLQlI=";
+        hash = "sha256-i+FgsLhHvFcWjkMFcTdW9toNC7omcV5k+dL0bAp6a0I=";
       };
 
       "3.14-x86_64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_x86_64";
         dist = "cp314";
-        hash = "sha256-L5i6ZmlOjyInetW7eRSII3Dsf5A0+Q2yGtDj258baGM=";
+        hash = "sha256-tgeadmnWJOvULRVxM5Vm5iz+ciX0taILjhZ3PqmoNXo=";
       };
       "3.14-aarch64-linux" = getSrcFromPypi {
         platform = "manylinux_2_27_aarch64";
         dist = "cp314";
-        hash = "sha256-bospqoUEY0tGt5kePGsQs7igHstpKJbmjD2IzmF0UUw=";
+        hash = "sha256-YJ3v+uo4jR7Z0cUQTY9gQXkfAHca3DBfcxa3QvUC/Ws=";
       };
       "3.14-aarch64-darwin" = getSrcFromPypi {
         platform = "macosx_11_0_arm64";
         dist = "cp314";
-        hash = "sha256-CBXsQpb7kz8FagpGVBPulXcbYXF4eOZ/hLy/8NXhqXU=";
+        hash = "sha256-k7jaGD8CNWA8RgtTDajNbrI+p/HGrcT4KkOmA1SX1GY=";
       };
     };
 in

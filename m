From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove fabiangd
Date: Thu, 19 Mar 2026 00:59:59 +0000
Message-ID: <501186.patch.9921d8c8ac3f@nixpkgs.nixlore.dev>
In-Reply-To: <501186@nixpkgs.nixlore.dev>
References: <501186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501186/commits/9921d8c8ac3fae7de015ac90be902050ce5365c7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ------
 pkgs/by-name/fp/fprettify/package.nix                | 2 +-
 pkgs/by-name/hy/hyper/package.nix                    | 1 -
 pkgs/by-name/py/pylint-exit/package.nix              | 2 +-
 pkgs/development/python-modules/anybadge/default.nix | 2 +-
 pkgs/development/python-modules/ipympl/default.nix   | 1 -
 pkgs/development/python-modules/qutip/default.nix    | 2 +-
 7 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5af04390231..50656cf1956b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8476,12 +8476,6 @@
     githubId = 116184;
     keys = [ { fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F"; } ];
   };
-  fabiangd = {
-    email = "fabian.g.droege@gmail.com";
-    name = "Fabian G. Dröge";
-    github = "FabianGD";
-    githubId = 40316600;
-  };
   fabianhauser = {
     email = "fabian.nixos@fh2.ch";
     github = "fabianhauser";
diff --git a/pkgs/by-name/fp/fprettify/package.nix b/pkgs/by-name/fp/fprettify/package.nix
index 06d6443f6120..71bae9aa8d1f 100644
--- a/pkgs/by-name/fp/fprettify/package.nix
+++ b/pkgs/by-name/fp/fprettify/package.nix
@@ -33,6 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "fprettify";
     homepage = "https://pypi.org/project/fprettify/";
     license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [ fabiangd ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index bc8b874c38d9..0765ad1482a3 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation rec {
     homepage = "https://hyper.is/";
     maintainers = with lib.maintainers; [
       puffnfresh
-      fabiangd
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/py/pylint-exit/package.nix b/pkgs/by-name/py/pylint-exit/package.nix
index 5a99780225ad..4809bc959940 100644
--- a/pkgs/by-name/py/pylint-exit/package.nix
+++ b/pkgs/by-name/py/pylint-exit/package.nix
@@ -37,6 +37,6 @@ buildPythonApplication rec {
     description = "Utility to handle pylint exit codes in an OS-friendly way";
     license = lib.licenses.mit;
     homepage = "https://github.com/jongracecox/pylint-exit";
-    maintainers = [ lib.maintainers.fabiangd ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
index cff2997e78ec..8f71314fd8f7 100644
--- a/pkgs/development/python-modules/anybadge/default.nix
+++ b/pkgs/development/python-modules/anybadge/default.nix
@@ -57,6 +57,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jongracecox/anybadge";
     changelog = "https://github.com/jongracecox/anybadge/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fabiangd ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
index 7f009c27b255..8f20837d27d9 100644
--- a/pkgs/development/python-modules/ipympl/default.nix
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -82,7 +82,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/matplotlib/jupyter-matplotlib";
     maintainers = with lib.maintainers; [
       jluttine
-      fabiangd
     ];
     license = lib.licenses.bsd3;
   };
diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 4014c1310060..b35b1857396b 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -96,7 +96,7 @@ buildPythonPackage rec {
     homepage = "https://qutip.org/";
     changelog = "https://github.com/qutip/qutip/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fabiangd ];
+    maintainers = [ ];
     badPlatforms = [
       # Tests fail at ~80%
       # ../tests/test_animation.py::test_result_state Fatal Python error: Aborted

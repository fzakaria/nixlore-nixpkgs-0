From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop vanzef
Date: Wed, 10 Sep 2025 06:57:58 +0000
Message-ID: <441692.patch.685c72d5570d@nixpkgs.nixlore.dev>
In-Reply-To: <441692@nixpkgs.nixlore.dev>
References: <441692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441692/commits/685c72d5570d354103506862b608ae5cff356f6e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2021.
---
 maintainers/maintainer-list.nix                             | 6 ------
 .../version-management/pass-git-helper/default.nix          | 1 -
 pkgs/by-name/cu/cups-kyocera/package.nix                    | 1 -
 pkgs/by-name/li/libkkc-data/package.nix                     | 1 -
 pkgs/by-name/li/libkkc/package.nix                          | 1 -
 pkgs/development/python-modules/furl/default.nix            | 1 -
 pkgs/development/python-modules/i3ipc/default.nix           | 1 -
 .../development/python-modules/orderedmultidict/default.nix | 1 -
 pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix   | 1 -
 9 files changed, 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f918b5c8eddf..9a8520fa3569 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26909,12 +26909,6 @@
     githubId = 223833;
     name = "Klaas van Schelven";
   };
-  vanzef = {
-    email = "vanzef@gmail.com";
-    github = "vanzef";
-    githubId = 12428837;
-    name = "Ivan Solyankin";
-  };
   varunpatro = {
     email = "varun.kumar.patro@gmail.com";
     github = "varunpatro";
diff --git a/pkgs/applications/version-management/pass-git-helper/default.nix b/pkgs/applications/version-management/pass-git-helper/default.nix
index ce6fbc5efade..1267fc3d2516 100644
--- a/pkgs/applications/version-management/pass-git-helper/default.nix
+++ b/pkgs/applications/version-management/pass-git-helper/default.nix
@@ -41,7 +41,6 @@ buildPythonApplication rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       hmenke
-      vanzef
     ];
     mainProgram = "pass-git-helper";
   };
diff --git a/pkgs/by-name/cu/cups-kyocera/package.nix b/pkgs/by-name/cu/cups-kyocera/package.nix
index 3b2d3b6ba504..c2da20adb21a 100644
--- a/pkgs/by-name/cu/cups-kyocera/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation {
     homepage = "https://www.kyoceradocumentsolutions.ru/index/service_support/download_center.false.driver.FS1040._.EN.html#";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = [ maintainers.vanzef ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/li/libkkc-data/package.nix b/pkgs/by-name/li/libkkc-data/package.nix
index dfd6d86a2899..85e9f3e7d256 100644
--- a/pkgs/by-name/li/libkkc-data/package.nix
+++ b/pkgs/by-name/li/libkkc-data/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
     description = "Language model data package for libkkc";
     homepage = "https://github.com/ueno/libkkc";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vanzef ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/li/libkkc/package.nix b/pkgs/by-name/li/libkkc/package.nix
index 5184abc5333c..0788ab0cc610 100644
--- a/pkgs/by-name/li/libkkc/package.nix
+++ b/pkgs/by-name/li/libkkc/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
     description = "Japanese Kana Kanji conversion input method library";
     homepage = "https://github.com/ueno/libkkc";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ vanzef ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
index 9d136aa97c10..54d1963deda5 100644
--- a/pkgs/development/python-modules/furl/default.nix
+++ b/pkgs/development/python-modules/furl/default.nix
@@ -51,6 +51,5 @@ buildPythonPackage rec {
     description = "Python library that makes parsing and manipulating URLs easy";
     homepage = "https://github.com/gruns/furl";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ vanzef ];
   };
 }
diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 599966b5e5bd..0ce762382a81 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -72,6 +72,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/altdesktop/i3ipc-python";
     changelog = "https://github.com/altdesktop/i3ipc-python/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ vanzef ];
   };
 }
diff --git a/pkgs/development/python-modules/orderedmultidict/default.nix b/pkgs/development/python-modules/orderedmultidict/default.nix
index 361ecc236318..b84ce2379f7a 100644
--- a/pkgs/development/python-modules/orderedmultidict/default.nix
+++ b/pkgs/development/python-modules/orderedmultidict/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     description = "Ordered Multivalue Dictionary";
     homepage = "https://github.com/gruns/orderedmultidict";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ vanzef ];
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
index fcc88b75e8be..93cc1b9daa4a 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-kkc/default.nix
@@ -42,6 +42,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/ueno/ibus-kkc";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ vanzef ];
   };
 }

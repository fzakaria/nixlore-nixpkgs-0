From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: retire coroa
Date: Tue, 28 Oct 2025 22:51:10 +0000
Message-ID: <456606.patch.d80eea2ae974@nixpkgs.nixlore.dev>
In-Reply-To: <456606@nixpkgs.nixlore.dev>
References: <456606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456606/commits/d80eea2ae9743a28af3e8fe0cf0bc24a29d53878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2013.
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/applications/audio/quodlibet/default.nix | 1 -
 pkgs/by-name/au/autorandr/package.nix         | 2 +-
 pkgs/by-name/ga/gammu/package.nix             | 2 +-
 pkgs/by-name/li/libunibreak/package.nix       | 2 +-
 5 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d672effcb02..29e7b4e3f241 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5239,12 +5239,6 @@
     githubId = 3077118;
     name = "David McFarland";
   };
-  coroa = {
-    email = "jonas@chaoflow.net";
-    github = "coroa";
-    githubId = 2552981;
-    name = "Jonas Hörsch";
-  };
   costrouc = {
     email = "chris.ostrouchov@gmail.com";
     github = "costrouc";
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 8d6518a1e323..18419b3de771 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -192,7 +192,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://quodlibet.readthedocs.io/en/latest";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      coroa
       pbogdan
     ];
   };
diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 02da6e73800e..7cd2591fae8b 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -82,7 +82,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/phillipberndt/autorandr/";
     description = "Automatically select a display configuration based on connected devices";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ coroa ];
+    maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "autorandr";
   };
diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 314a94685be0..5f820b0c2469 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     description = "Command line utility and library to control mobile phones";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.coroa ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index 978406d4bffa..a3814f545203 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     description = "Implementation of line breaking and word breaking algorithms as in the Unicode standard";
     license = licenses.zlib;
     platforms = platforms.unix;
-    maintainers = [ maintainers.coroa ];
+    maintainers = [ ];
   };
 }

From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ilian
Date: Thu, 15 Jan 2026 23:22:20 +0000
Message-ID: <480517.patch.6917287ec64e@nixpkgs.nixlore.dev>
In-Reply-To: <480517@nixpkgs.nixlore.dev>
References: <480517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480517/commits/6917287ec64e1ec196cf75bd57d0f971a801faa6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                 | 6 ------
 pkgs/applications/audio/reaper/default.nix      | 1 -
 pkgs/by-name/bo/bonzomatic/package.nix          | 2 +-
 pkgs/by-name/oc/oci-cli/package.nix             | 1 -
 pkgs/by-name/rp/rpcs3/package.nix               | 4 +---
 pkgs/development/python-modules/oci/default.nix | 4 +---
 6 files changed, 3 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1b554157a545..ef81236d3dce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11059,12 +11059,6 @@
     githubId = 16514431;
     name = "Ilham AM";
   };
-  ilian = {
-    email = "nixos@ilian.dev";
-    github = "ilian";
-    githubId = 25505957;
-    name = "ilian";
-  };
   iliayar = {
     email = "iliayar3@gmail.com";
     github = "iliayar";
diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 24abf4d5e269..71e8ef6cd0d4 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -149,7 +149,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [
       atinba
-      ilian
       viraptor
     ];
   };
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index e1ee65d74f21..228922254ea3 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Live shader coding tool and Shader Showdown workhorse";
     homepage = "https://github.com/gargaj/bonzomatic";
     license = lib.licenses.unlicense;
-    maintainers = [ lib.maintainers.ilian ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 5eed64584ce2..75426da8984c 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -108,7 +108,6 @@ py.pkgs.buildPythonApplication rec {
       upl
     ];
     maintainers = with lib.maintainers; [
-      ilian
       FKouhai
     ];
   };
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 850b25968ca2..3b6c304a1f5f 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -173,9 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
-    maintainers = with lib.maintainers; [
-      ilian
-    ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Only;
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 9c6b6aa84987..28b30dbed141 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -52,8 +52,6 @@ buildPythonPackage rec {
       asl20 # or
       upl
     ];
-    maintainers = with lib.maintainers; [
-      ilian
-    ];
+    maintainers = [ ];
   };
 }

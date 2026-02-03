From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop andrewrk
Date: Tue, 03 Feb 2026 19:21:02 +0000
Message-ID: <486652.patch.68e44b479fb9@nixpkgs.nixlore.dev>
In-Reply-To: <486652@nixpkgs.nixlore.dev>
References: <486652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486652/commits/68e44b479fb91def560d04f83e8e3b8aaf39f5dc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/li/libebur128/package.nix     | 2 +-
 pkgs/by-name/li/liblaxjson/package.nix     | 2 +-
 pkgs/by-name/li/libsoundio/package.nix     | 2 +-
 pkgs/by-name/rh/rhash/package.nix          | 2 +-
 pkgs/by-name/wo/wolfebin/package.nix       | 2 +-
 pkgs/development/compilers/zig/generic.nix | 2 +-
 7 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1f632d50fc3..c9795fcbd949 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1744,12 +1744,6 @@
     matrix = "@andrew:kvalhe.im";
     name = "Andrew Kvalheim";
   };
-  andrewrk = {
-    email = "superjoe30@gmail.com";
-    github = "andrewrk";
-    githubId = 106511;
-    name = "Andrew Kelley";
-  };
   andrewzah = {
     name = "Andrew Zah";
     github = "andrewzah";
diff --git a/pkgs/by-name/li/libebur128/package.nix b/pkgs/by-name/li/libebur128/package.nix
index 335b4ac1f053..b183b2a47a7a 100644
--- a/pkgs/by-name/li/libebur128/package.nix
+++ b/pkgs/by-name/li/libebur128/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Implementation of the EBU R128 loudness standard";
     homepage = "https://github.com/jiixyj/libebur128";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.andrewrk ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/liblaxjson/package.nix b/pkgs/by-name/li/liblaxjson/package.nix
index 088349952e3a..af649ead2966 100644
--- a/pkgs/by-name/li/liblaxjson/package.nix
+++ b/pkgs/by-name/li/liblaxjson/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
-    maintainers = [ lib.maintainers.andrewrk ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/li/libsoundio/package.nix b/pkgs/by-name/li/libsoundio/package.nix
index 0583b930632b..d3dc8d8a28f9 100644
--- a/pkgs/by-name/li/libsoundio/package.nix
+++ b/pkgs/by-name/li/libsoundio/package.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://libsound.io/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.andrewrk ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index 9849fea3ac1b..ab82a856ec70 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     description = "Console utility and library for computing and verifying hash sums of files";
     license = lib.licenses.bsd0;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ andrewrk ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/wo/wolfebin/package.nix b/pkgs/by-name/wo/wolfebin/package.nix
index 60f5f8314563..baaab4817215 100644
--- a/pkgs/by-name/wo/wolfebin/package.nix
+++ b/pkgs/by-name/wo/wolfebin/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/thejoshwolfe/wolfebin";
     description = "Quick and easy file sharing";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ andrewrk ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 3a64173a8521..69ecd4b21a6f 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ziglang.org/";
     changelog = "https://ziglang.org/download/${finalAttrs.version}/release-notes.html";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ andrewrk ];
+    maintainers = [ ];
     teams = [ lib.teams.zig ];
     mainProgram = "zig";
     platforms = lib.platforms.unix;

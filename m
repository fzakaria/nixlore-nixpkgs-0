From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] isle-portable: 0-unstable-2025-11-15 -> 0-unstable-2026-01-31
Date: Wed, 04 Feb 2026 03:05:49 +0000
Message-ID: <486810.patch.b7b7e0f9338f@nixpkgs.nixlore.dev>
In-Reply-To: <486810@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810/commits/b7b7e0f9338f19ed06120ccf5569bc166b691bf8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 87747926c26e..51c69d39f8f2 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -26,6 +26,7 @@
   alsa-lib,
   sdl3,
   iniparser,
+  libweaver,
 
   # Options
   imguiDebug ? false,
@@ -35,13 +36,13 @@
 stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   pname = "isle-portable";
-  version = "0-unstable-2025-11-15";
+  version = "0-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "isledecomp";
     repo = "isle-portable";
-    rev = "d182a8057c5c0827c33639367b7e00e9ab389e78";
-    hash = "sha256-V3jmUUzTkLKUwa/mCtp+UbJNAmHlrrDIKGimKOJOJss=";
+    rev = "03cb40190a1aedea23b857942d14359c86ad3857";
+    hash = "sha256-YGj+2FzotNmHrYBHmlMt6xuSXgXWa6j3rmukjUyGegA=";
     fetchSubmodules = true;
   };
 
@@ -66,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     sdl3
     iniparser
+    libweaver
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11

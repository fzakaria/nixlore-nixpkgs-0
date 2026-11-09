From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.14.1 -> 0.15.0
Date: Mon, 09 Nov 2026 23:31:55 +0000
Message-ID: <585775.patch.b03dea3b6ad1@nixpkgs.nixlore.dev>
In-Reply-To: <585775@nixpkgs.nixlore.dev>
References: <585775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585775/commits/b03dea3b6ad1bf44bf34b4eacfde0dac016e59d9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fooyin/fooyin/releases/tag/v0.15.0
---
 pkgs/by-name/fo/fooyin/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 95233a6507bc..526dbe172e78 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -22,6 +22,8 @@
   libpulseaudio,
   libsndfile,
   libvorbis,
+  libx11,
+  libxcb,
   mpg123,
   nix-update-script,
   opusfile,
@@ -38,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0EtAmgIZNHMvg9sKimAdiG1EnVBN5i4Jj3dIYFvNqKk=";
+    hash = "sha256-WOL3ZjJAN4JUthHN3rUj1GXr0jazz+4zeeIGOc3wzLA=";
   };
 
   __structuredAttrs = true;
@@ -69,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     kdsingleapplication
     zlib
     libarchive
+    libx11
+    libxcb
     # output plugins
     alsa-lib
     jack2

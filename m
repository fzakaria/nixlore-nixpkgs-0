From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/42] bolt-launcher: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:24 +0000
Message-ID: <597089.patch.066cd5f4dbf0@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/066cd5f4dbf033cd17caada7adf6f52d2d373bb6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index d8c684da9545..3e7a8d6601f7 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -6,7 +6,7 @@
   cmake,
   ninja,
   libarchive,
-  libz,
+  zlib,
   cef-binary,
   luajit,
   libxxf86vm,
@@ -75,7 +75,7 @@ let
       libx11
       libxcb
       libarchive
-      libz
+      zlib
       cef
       jdk17
     ];
@@ -133,7 +133,7 @@ buildFHSEnv {
       pango
       cairo
       gdk-pixbuf
-      libz
+      zlib
       libcap
       libsecret
       SDL2

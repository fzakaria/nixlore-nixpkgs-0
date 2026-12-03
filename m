From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/42] todesk: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:58 +0000
Message-ID: <597089.patch.644a142dddf8@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/644a142dddf8e53713054aebd38a019f30ba9988
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todesk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index af90b505eaae..eb3db621737b 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -31,7 +31,7 @@
   gtk3,
   gdk-pixbuf,
   pango,
-  libz,
+  zlib,
   libayatana-appindicator,
 }:
 
@@ -81,7 +81,7 @@ buildFHSEnv {
     libxi
     systemdMinimal
     glib
-    libz
+    zlib
     bash
     coreutils
     libx11

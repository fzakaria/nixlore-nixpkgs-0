From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdstyler: fix build, pin to ffmpeg_7
Date: Fri, 28 Nov 2025 04:29:03 +0000
Message-ID: <465822.patch.ac32bbf97d00@nixpkgs.nixlore.dev>
In-Reply-To: <465822@nixpkgs.nixlore.dev>
References: <465822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465822/commits/ac32bbf97d00dcb75cd8052144da47d7a3c0424a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73dab14c3dacd94606ea589b0474d70ca2589e45)
---
 pkgs/by-name/dv/dvdstyler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dv/dvdstyler/package.nix b/pkgs/by-name/dv/dvdstyler/package.nix
index d845151b3e62..1c4b7170db59 100644
--- a/pkgs/by-name/dv/dvdstyler/package.nix
+++ b/pkgs/by-name/dv/dvdstyler/package.nix
@@ -8,7 +8,7 @@
   docbook-xsl-nons,
   dvdauthor,
   dvdplusrwtools,
-  ffmpeg,
+  ffmpeg_7,
   flex,
   fontconfig,
   gettext,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     cdrtools
     dvdauthor
     dvdplusrwtools
-    ffmpeg
+    ffmpeg_7
     fontconfig
     glib
     libexif

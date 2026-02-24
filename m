From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtwebengine: Add expat
Date: Tue, 24 Feb 2026 22:38:23 +0000
Message-ID: <493824.patch.0250e926f9b4@nixpkgs.nixlore.dev>
In-Reply-To: <493824@nixpkgs.nixlore.dev>
References: <493824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493824/commits/0250e926f9b4d7ec0a8f50b7416bce2968c3e085
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 7e59defa4f05..cb42d9d3ce0e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -20,6 +20,7 @@
   pkgsBuildTarget,
   pkgsBuildBuild,
 
+  expat,
   libxdamage,
   libxcomposite,
   xrandr,
@@ -357,6 +358,7 @@ qtModule (
       harfbuzz
       icu
 
+      expat
       libevent
       ffmpeg_7
     ]

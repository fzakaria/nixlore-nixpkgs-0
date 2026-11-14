From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] play-with-mpv: use `yt-dlp` instead of `youtube-dl`
Date: Sat, 14 Nov 2026 08:30:28 +0000
Message-ID: <588018.patch.b3a42612ae8c@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/b3a42612ae8c6d70f3996dbbfbf1585f784df52e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/play-with-mpv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/play-with-mpv/package.nix b/pkgs/by-name/pl/play-with-mpv/package.nix
index 1740c8159264..876744d4a914 100644
--- a/pkgs/by-name/pl/play-with-mpv/package.nix
+++ b/pkgs/by-name/pl/play-with-mpv/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   fetchurl,
-  youtube-dl,
+  yt-dlp,
 }:
 
 let
@@ -47,7 +47,7 @@ python3Packages.buildPythonApplication {
   ];
 
   propagatedBuildInputs = [
-    youtube-dl
+    yt-dlp
   ];
 
   # package has no tests

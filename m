From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] headlines: use `yt-dlp` instead of `youtube-dl`
Date: Sat, 14 Nov 2026 08:30:26 +0000
Message-ID: <588018.patch.f254de91fe24@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/f254de91fe24de9d6a58ec6df8e301cf1ce25ab0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headlines/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headlines/package.nix b/pkgs/by-name/he/headlines/package.nix
index 46fb7bc3f323..a94589b95c30 100644
--- a/pkgs/by-name/he/headlines/package.nix
+++ b/pkgs/by-name/he/headlines/package.nix
@@ -17,7 +17,7 @@
   fetchFromGitLab,
   wrapGAppsHook4,
   xdg-utils,
-  youtube-dl,
+  yt-dlp,
   ffmpeg,
 }:
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : "${
         lib.makeBinPath [
           xdg-utils
-          youtube-dl
+          yt-dlp
           ffmpeg
         ]
       }"

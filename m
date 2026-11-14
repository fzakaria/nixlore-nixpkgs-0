From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] kodi-cli: use `yt-dlp` instead of `youtube-dl`
Date: Sat, 14 Nov 2026 08:30:27 +0000
Message-ID: <588018.patch.7d04d1f9b2d1@nixpkgs.nixlore.dev>
In-Reply-To: <588018@nixpkgs.nixlore.dev>
References: <588018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588018/commits/7d04d1f9b2d1a20477c3481eba2c68ada74c734a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kodi-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kodi-cli/package.nix b/pkgs/by-name/ko/kodi-cli/package.nix
index ae403df42e86..9d10ae26d54e 100644
--- a/pkgs/by-name/ko/kodi-cli/package.nix
+++ b/pkgs/by-name/ko/kodi-cli/package.nix
@@ -6,7 +6,7 @@
   curl,
   bash,
   jq,
-  youtube-dl,
+  yt-dlp,
   zenity,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
         bash
         zenity
         jq
-        youtube-dl
+        yt-dlp
       ]
     }
   '';

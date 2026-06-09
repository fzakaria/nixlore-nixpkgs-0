From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-ffmpeg: 7.1.4-1 -> 7.1.4-3
Date: Tue, 09 Jun 2026 07:52:28 +0000
Message-ID: <529801.patch.ac97ad7381c7@nixpkgs.nixlore.dev>
In-Reply-To: <529801@nixpkgs.nixlore.dev>
References: <529801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529801/commits/ac97ad7381c7dd21015accbc019a0458100c2053
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd8a591b2d7230b14fb46621305cb1f527805dc5)
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 4100158669c9..0b5e59a90e85 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "7.1.4-1";
+  version = "7.1.4-3";
 in
 
 (ffmpeg_7-full.override {
@@ -14,7 +14,7 @@ in
     owner = "jellyfin";
     repo = "jellyfin-ffmpeg";
     tag = "v${version}";
-    hash = "sha256-VijSSbtcaeQNf1UwpPKTIfzAHHp2BHvBdhXeigTQEbI=";
+    hash = "sha256-3aPiR4BJrR/5UFKRbrK8IbyW6HN9wC6oTSYKH4Ak4EU=";
   };
 }).overrideAttrs
   (old: {

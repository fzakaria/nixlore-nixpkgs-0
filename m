From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg: switch patch to gitweb
Date: Wed, 04 Nov 2026 11:02:41 +0000
Message-ID: <583143.patch.8bb18df056ab@nixpkgs.nixlore.dev>
In-Reply-To: <583143@nixpkgs.nixlore.dev>
References: <583143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583143/commits/8bb18df056abf37011949abc24583d6ce1d407f0
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix hash
---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 4bd59a26f92d..78e88d9af700 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -522,8 +522,8 @@ stdenv.mkDerivation (
         # https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/24663
         (fetchpatch2 {
           name = "openapv-1.1-compat.patch";
-          url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";
-          hash = "sha256-M3Zz5GMJrVIS83MDmYGreuzyb8VMC+jDgRoIRTvSf0U=";
+          url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/c54710db21c1827dbc3e47658a562525af0fe528";
+          hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
         })
       ];
 

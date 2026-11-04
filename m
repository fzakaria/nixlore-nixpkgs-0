From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] ffmpeg: fix hash
Date: Wed, 04 Nov 2026 10:08:35 +0000
Message-ID: <583126.patch.a8acb31d9278@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/a8acb31d92785ecde0602483f08d03a5256440cc
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index ed90aacf0893..4bd59a26f92d 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -523,7 +523,7 @@ stdenv.mkDerivation (
         (fetchpatch2 {
           name = "openapv-1.1-compat.patch";
           url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/c54710db21c1827dbc3e47658a562525af0fe528.patch";
-          hash = "sha256-ENpPDEHtl3kj/UF52hfV+LwvO7CUaK8UvTy+OAYlWFw=";
+          hash = "sha256-M3Zz5GMJrVIS83MDmYGreuzyb8VMC+jDgRoIRTvSf0U=";
         })
       ];
 

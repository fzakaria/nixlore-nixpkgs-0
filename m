From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmpeg: fix patch hash
Date: Wed, 04 Nov 2026 11:02:40 +0000
Message-ID: <583143.patch.4ed6b21c5a0e@nixpkgs.nixlore.dev>
In-Reply-To: <583143@nixpkgs.nixlore.dev>
References: <583143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583143/commits/4ed6b21c5a0e651b7ad4aa6a33e2fda296fdebe7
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
 

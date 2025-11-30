From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-web: bump to nodejs_22
Date: Sun, 30 Nov 2025 16:20:36 +0000
Message-ID: <466607.patch.43bbc53b5886@nixpkgs.nixlore.dev>
In-Reply-To: <466607@nixpkgs.nixlore.dev>
References: <466607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466607/commits/43bbc53b58867476527d9c893b02813d921adb86
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-web/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-web/package.nix b/pkgs/by-name/je/jellyfin-web/package.nix
index c0dcafedf66b..9120fc7c5917 100644
--- a/pkgs/by-name/je/jellyfin-web/package.nix
+++ b/pkgs/by-name/je/jellyfin-web/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  nodejs_20,
+  nodejs_22,
   nix-update-script,
   pkg-config,
   xcbuild,
@@ -24,7 +24,7 @@ buildNpmPackage rec {
       hash = "sha256-rsAxV3ABO1HYnVsvsIMMoWizPuFL0GyfKNUGYkqFxBc=";
     };
 
-  nodejs = nodejs_20; # does not build with 22
+  nodejs = nodejs_22; # does not currently build with 24
 
   postPatch = ''
     substituteInPlace webpack.common.js \

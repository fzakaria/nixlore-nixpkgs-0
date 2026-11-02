From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfect_dark: 0-unstable-2026-08-13 -> 0-unstable-2026-10-27
Date: Mon, 02 Nov 2026 21:51:54 +0000
Message-ID: <582427.patch.ca91bef1bfae@nixpkgs.nixlore.dev>
In-Reply-To: <582427@nixpkgs.nixlore.dev>
References: <582427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582427/commits/ca91bef1bfae4d2903bbbcd1982e11f41c26f3f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9f959ee0e01d5118611842d57393b57b9f3de2d)
---
 pkgs/by-name/pe/perfect_dark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index f8e06b8a6aa7..b8838979df19 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -22,13 +22,13 @@ assert lib.assertOneOf "romID" romID roms;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfect_dark";
-  version = "0-unstable-2026-08-13";
+  version = "0-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "perfect-dark-pc-port";
     repo = "perfect_dark";
-    rev = "32a1cb9f268dd3ac73016801025c6bbbfa20130f";
-    hash = "sha256-tKCIm5GbSQC4b2N61zwluUq3IPZUiIi4q5qktgQji1E=";
+    rev = "a4b58e6dd14d5842d588e9841efa8bceb8b86fc3";
+    hash = "sha256-aa27mRZ3tzLuo5uDJmB9t/jfujZByEGBGRK+yk202Lo=";
 
     postFetch = ''
       pushd $out

From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] av1an: fix build, pin ffmpeg_7
Date: Fri, 28 Nov 2025 05:17:32 +0000
Message-ID: <465841.patch.97f5905196a7@nixpkgs.nixlore.dev>
In-Reply-To: <465841@nixpkgs.nixlore.dev>
References: <465841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465841/commits/97f5905196a7c0327fb53c52aa29820f74ce2bbd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d22fdcc2783c04a5116fe851314b2cecfca7fbe)
---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index c2c179b8e1a7..9a57f54fc2f8 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  ffmpeg,
+  ffmpeg_7,
   libaom,
   nasm,
   nix-update-script,
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_7
     vapoursynth
   ];
 

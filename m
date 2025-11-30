From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neothesia: pin ffmpeg to `ffmpeg_7`
Date: Sun, 30 Nov 2025 12:24:54 +0000
Message-ID: <466550.patch.e7509ac32bae@nixpkgs.nixlore.dev>
In-Reply-To: <466550@nixpkgs.nixlore.dev>
References: <466550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466550/commits/e7509ac32bae069f30ce2fbe5bded45e8586efad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes a build issue caused by bumping to ffmpeg 8.0

(cherry picked from commit 24943fa78de44cc869ce611635ac95bec4c99313)
---
 pkgs/by-name/ne/neothesia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index a03011d17c9a..e3de241ad2d6 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -2,7 +2,7 @@
   rustPlatform,
   fetchFromGitHub,
   lib,
-  ffmpeg,
+  ffmpeg_7,
   pkg-config,
   alsa-lib,
   wayland,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage {
   inherit src version;
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_7
     alsa-lib
   ];
 

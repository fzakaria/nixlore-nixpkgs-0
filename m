From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] av1an-unwrapped: fix build with system libs
Date: Sat, 07 Nov 2026 21:14:25 +0000
Message-ID: <584698.patch.fd09a0ae5fe9@nixpkgs.nixlore.dev>
In-Reply-To: <584698@nixpkgs.nixlore.dev>
References: <584698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584698/commits/fd09a0ae5fe96fbee689a2fe62a969d5dc7e15bd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/av/av1an-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
index 548afa8bbcf4..985f9076ccab 100644
--- a/pkgs/by-name/av/av1an-unwrapped/package.nix
+++ b/pkgs/by-name/av/av1an-unwrapped/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   ffmpeg_7,
   libaom,
+  libgit2,
   nasm,
   nix-update-script,
   pkg-config,
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     ffmpeg_7
+    libgit2
     vapoursynth
   ];
 

From: "Hikiru" <hikiruu@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] palettum: fix ffmpeg dependancy
Date: Wed, 26 Nov 2025 00:20:10 +0000
Message-ID: <465104.patch.4cc78919f546@nixpkgs.nixlore.dev>
In-Reply-To: <465104@nixpkgs.nixlore.dev>
References: <465104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465104/commits/4cc78919f54665b11a2cbe0e371659b395f5dc27
X-GitHub-Login: Hikiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palettum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/palettum/package.nix b/pkgs/by-name/pa/palettum/package.nix
index c5d6eabbf8f2..5cfe1daf5836 100644
--- a/pkgs/by-name/pa/palettum/package.nix
+++ b/pkgs/by-name/pa/palettum/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  ffmpeg,
+  ffmpeg_7,
   vulkan-loader,
   versionCheckHook,
   nix-update-script,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_7
     vulkan-loader
   ];
 

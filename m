From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-utils: pin to ffmpeg 8.x
Date: Tue, 18 Aug 2026 13:00:45 +0000
Message-ID: <553915.patch.3231c535bd90@nixpkgs.nixlore.dev>
In-Reply-To: <553915@nixpkgs.nixlore.dev>
References: <553915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553915/commits/3231c535bd90473f7f0f03805f2aaea79d6892ed
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API breakage, reported upstream in sjourdois/wlr-utils#8.
---
 pkgs/by-name/wl/wlr-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
index 8e1b75d4c7ed..fbd519746e21 100644
--- a/pkgs/by-name/wl/wlr-utils/package.nix
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libGL,
-  ffmpeg,
+  ffmpeg_8,
   leptonica,
   libgbm,
   libxkbcommon,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_8
     leptonica
     libgbm
     libxkbcommon

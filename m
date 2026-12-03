From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] highscore-mupen64plus-video-parallel: 0-unstable-2026-04-10 -> 0-unstable-2026-07-29
Date: Thu, 03 Dec 2026 17:17:01 +0000
Message-ID: <597118.patch.c0e9e9f8c055@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/c0e9e9f8c0550b20ff5de14699f5a87739d61cf4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../hi/highscore-mupen64plus-video-parallel/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
index 1cb809031111..7c899830207a 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mupen64plus-video-parallel";
-  version = "0-unstable-2026-04-10";
+  version = "0-unstable-2026-07-29";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "parallel-rdp";
-    rev = "cee71758e013b899182ea4e2e77d9d77544a98cc";
-    hash = "sha256-4krPaQ+2kTMGxUfGbL9yyz/qp2rTHtOC5F6zE+0NrGo=";
+    rev = "2cdcce76c3cbdf76997f7dc5e5d0e0a98993f5fa";
+    hash = "sha256-281V4szO89N7GtdAm8jwhtkq4507qmvaYwE+rnrI7BA=";
   };
 
   strictDeps = true;

From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] highscore-mupen64plus-rsp-parallel: 0-unstable-2025-02-10 -> 0-unstable-2026-05-13
Date: Thu, 03 Dec 2026 17:17:00 +0000
Message-ID: <597118.patch.e36c5e9b6a2a@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/e36c5e9b6a2a0b31f6ed41a46cace7fe32d6f1e6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
index 2ddff79f0b5e..873c96203838 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mupen64plus-rsp-parallel";
-  version = "0-unstable-2025-02-10";
+  version = "0-unstable-2026-05-13";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "parallel-rsp";
-    rev = "738c95cdb3acdc6340b3047e27d6c256e8bc81a6";
+    rev = "7d06b0da428f39131ef3350d0e1f1f223cb15dc0";
     hash = "sha256-5Fxs1f9bl2uIahX2ToGILZe2Hu7iewLSND6ntuySd7A=";
   };
 

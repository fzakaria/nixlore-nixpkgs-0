From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL: 1.2.76 -> 1.2.78
Date: Sat, 03 Oct 2026 03:27:01 +0000
Message-ID: <569657.patch.e609f636ecd7@nixpkgs.nixlore.dev>
In-Reply-To: <569657@nixpkgs.nixlore.dev>
References: <569657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569657/commits/e609f636ecd7826c298fd5217c7c5e4f3cbd183d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl12-compat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl12-compat/package.nix b/pkgs/by-name/sd/sdl12-compat/package.nix
index d6916bee7b86..636e2641ca83 100644
--- a/pkgs/by-name/sd/sdl12-compat/package.nix
+++ b/pkgs/by-name/sd/sdl12-compat/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl12-compat";
-  version = "1.2.76";
+  version = "1.2.78";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "sdl12-compat";
     rev = "release-" + finalAttrs.version;
-    hash = "sha256-hSHtYFn4gr8Y9cNyLBT6frDgidNCRENPtTrtGfgH3po=";
+    hash = "sha256-vq7ZzcBl8zh4KugNPcI5dVL7pg7g5KcC+6hlcHEmcLo=";
   };
 
   strictDeps = true;

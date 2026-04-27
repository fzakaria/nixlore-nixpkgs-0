From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] coc-cmake: migrate from fetcherVersion = 2 to fetcherVersion = 3
Date: Mon, 27 Apr 2026 15:36:32 +0000
Message-ID: <514072.patch.c7cf51e0163e@nixpkgs.nixlore.dev>
In-Reply-To: <514072@nixpkgs.nixlore.dev>
References: <514072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514072/commits/c7cf51e0163e380e4e6c389cd7ae17ad622b1b8f
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coc-cmake/package.nix b/pkgs/by-name/co/coc-cmake/package.nix
index c50ab33dad33..22379cc0709c 100644
--- a/pkgs/by-name/co/coc-cmake/package.nix
+++ b/pkgs/by-name/co/coc-cmake/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     pnpm = pnpm_8;
-    fetcherVersion = 2;
-    hash = "sha256-wQ9dcqY7BVXc7wpsHlYNpc7utL1+MkdTCu77Wh8+QWc=";
+    fetcherVersion = 3;
+    hash = "sha256-h/ND/665MpcPaDIR1Bb5iPrHmoNysr9vuFk1I0fFP34=";
   };
 
   pnpmWorkspaces = [ "coc-cmake" ];

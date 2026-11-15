From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nawk: 20260426 -> 20261106
Date: Sun, 15 Nov 2026 12:31:16 +0000
Message-ID: <588580.patch.bf8aa12596a8@nixpkgs.nixlore.dev>
In-Reply-To: <588580@nixpkgs.nixlore.dev>
References: <588580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588580/commits/bf8aa12596a8585e49b447e24a0c90d60abb33fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nawk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nawk/package.nix b/pkgs/by-name/na/nawk/package.nix
index 3927a19ba362..e3d6a596c58d 100644
--- a/pkgs/by-name/na/nawk/package.nix
+++ b/pkgs/by-name/na/nawk/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nawk";
-  version = "20260426";
+  version = "20261106";
 
   src = fetchFromGitHub {
     owner = "onetrueawk";
     repo = "awk";
     rev = finalAttrs.version;
-    hash = "sha256-ndhSOl4xEwbDQ51g7yuwe3MOfmQrzePuanmyXYhWp+I=";
+    hash = "sha256-v1xTlB780Wnappw3sj4+xkX+2G1jZWyVVVrJz0L6Va8=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];

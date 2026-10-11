From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shattered-pixel-dungeon: 4.0.1 -> 4.0.2
Date: Sun, 11 Oct 2026 09:30:33 +0000
Message-ID: <572749.patch.461a55aad0a7@nixpkgs.nixlore.dev>
In-Reply-To: <572749@nixpkgs.nixlore.dev>
References: <572749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572749/commits/461a55aad0a76af93505404ac217c2f039365d2c
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shattered-pixel-dungeon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
index d570504f77b5..1b6bf0f252b1 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/package.nix
@@ -6,13 +6,13 @@
 
 callPackage ./generic.nix rec {
   pname = "shattered-pixel-dungeon";
-  version = "4.0.1";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "00-Evan";
     repo = "shattered-pixel-dungeon";
     tag = "v${version}";
-    hash = "sha256-5O18s/rTXArhE6RdU75HdI2o1ejbsrLhOtYDBpSV7IU=";
+    hash = "sha256-zikKyniUgLisM2HeWddHqhhA9t8jlVQiaV0RS7wlVkM=";
   };
 
   patches = [ ];

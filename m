From: "asiantuntija" <8327991+asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-desktop: 1.55.0 -> 1.57.0
Date: Sun, 25 Oct 2026 07:34:58 +0000
Message-ID: <578652.patch.0e22c23f5e33@nixpkgs.nixlore.dev>
In-Reply-To: <578652@nixpkgs.nixlore.dev>
References: <578652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578652/commits/0e22c23f5e33c18d24cf0d3c784c5b7dde250b71
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaif-goose/goose/releases/tag/v1.57.0

Depends on goose-cli update to 1.57.0: the version and src are
inherited from goose-cli, so only the pnpmDeps hash is updated.

Assisted-by: goose (Qwen3.8 Flash Next)
---
 pkgs/by-name/go/goose-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index cf58ecbeb20e..485567271fa6 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-zdWZTQ4l0ULsCDBIosAV/pBe5zFTYjLrTcNFq30C3F8=";
+    hash = "sha256-8HHnAdE5A1W/yoSMoJXAKDtqDpQvH8YmCc5CRAoLrjc=";
   };
 
   strictDeps = true;

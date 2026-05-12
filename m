From: "Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarto: don't remove bin/tools in installPhase
Date: Tue, 12 May 2026 06:44:16 +0000
Message-ID: <519276.patch.3a1de24a0c55@nixpkgs.nixlore.dev>
In-Reply-To: <519276@nixpkgs.nixlore.dev>
References: <519276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519276/commits/3a1de24a0c55f147a889f0f107aecc2ca7cb42f9
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quarto/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index f7d808b2cd30..ced98bbecddc 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -74,8 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin $out/share
 
-    rm -r bin/tools
-
     mv bin/* $out/bin
     mv share/* $out/share
 

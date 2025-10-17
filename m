From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fna3d: fix license meta to zlib
Date: Fri, 17 Oct 2025 14:52:48 +0000
Message-ID: <452952.patch.42ee273a97da@nixpkgs.nixlore.dev>
In-Reply-To: <452952@nixpkgs.nixlore.dev>
References: <452952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452952/commits/42ee273a97dae19ee32f4039704870d9b823b4fe
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FNA3D is not licensed under the MS-PL, rather it is licensed under the
zlib license. See https://github.com/FNA-XNA/FNA3D/blob/25.10/README
and https://github.com/FNA-XNA/FNA3D/blob/25.10/LICENSE
---
 pkgs/by-name/fn/fna3d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
index f93ce8c7d5a2..dc63bb22113e 100644
--- a/pkgs/by-name/fn/fna3d/package.nix
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Accuracy-focused XNA4 reimplementation for open platforms";
     homepage = "https://fna-xna.github.io/";
-    license = lib.licenses.mspl;
+    license = lib.licenses.zlib;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mrtnvgr ];
   };

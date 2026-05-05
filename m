From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripmime: set license
Date: Tue, 05 May 2026 19:14:36 +0000
Message-ID: <516992.patch.f13e579a7498@nixpkgs.nixlore.dev>
In-Reply-To: <516992@nixpkgs.nixlore.dev>
References: <516992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516992/commits/f13e579a7498b1d18efed3d411c0defc4e5478b2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/inflex/ripMIME/blob/master/LICENSE
---
 pkgs/by-name/ri/ripmime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/ripmime/package.nix b/pkgs/by-name/ri/ripmime/package.nix
index 65cd963349fe..ae4f255d5f7d 100644
--- a/pkgs/by-name/ri/ripmime/package.nix
+++ b/pkgs/by-name/ri/ripmime/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://pldaniels.com/ripmime/";
     platforms = lib.platforms.all;
     mainProgram = "ripmime";
+    license = lib.licenses.bsd3;
   };
 
   passthru = {

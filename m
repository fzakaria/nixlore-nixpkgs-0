From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] morewaita-icon-theme: remove kachick from maintainers
Date: Sun, 09 Nov 2025 05:21:26 +0000
Message-ID: <459968.patch.e2bef78bfecf@nixpkgs.nixlore.dev>
In-Reply-To: <459968@nixpkgs.nixlore.dev>
References: <459968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459968/commits/e2bef78bfecfd3bad84a93dab2ee6c1fbb507a10
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The temporary workarounds were removed in 5e0368d0ce41a10c1f2ca7b4474745f6775c8835.
---
 pkgs/by-name/mo/morewaita-icon-theme/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 409e80bb3d52..b587cd65ee6f 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -45,7 +45,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       pkosel
-      kachick
     ];
   };
 })

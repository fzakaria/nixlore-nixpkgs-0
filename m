From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: drop yayayayaka from maintainers
Date: Wed, 06 May 2026 09:15:07 +0000
Message-ID: <517236.patch.de6e5bac4f9e@nixpkgs.nixlore.dev>
In-Reply-To: <517236@nixpkgs.nixlore.dev>
References: <517236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517236/commits/de6e5bac4f9e5ce115460f8f61ded3553ff791ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3bfdbef829a4605910862a119c6df83fbcaa930)
---
 pkgs/by-name/pl/pleroma/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index e9d07ffe1355..c7e59d596b3d 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -201,7 +201,6 @@ beamPackages.mixRelease rec {
     maintainers = with lib.maintainers; [
       picnoir
       kloenk
-      yayayayaka
     ];
     platforms = lib.platforms.unix;
   };

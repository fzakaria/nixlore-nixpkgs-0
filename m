From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: drop yayayayaka from maintainers
Date: Wed, 06 May 2026 07:03:20 +0000
Message-ID: <517161.patch.e3bfdbef829a@nixpkgs.nixlore.dev>
In-Reply-To: <517161@nixpkgs.nixlore.dev>
References: <517161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517161/commits/e3bfdbef829a4605910862a119c6df83fbcaa930
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/pleroma/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 4c99d73b22f7..ffe434bf14f9 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -232,7 +232,6 @@ beamPackages.mixRelease rec {
     maintainers = with lib.maintainers; [
       picnoir
       kloenk
-      yayayayaka
     ];
     platforms = lib.platforms.unix;
   };

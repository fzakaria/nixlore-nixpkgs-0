From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: remove self from maintainers list
Date: Tue, 23 Sep 2025 19:33:34 +0000
Message-ID: <445626.patch.fb0d18407e83@nixpkgs.nixlore.dev>
In-Reply-To: <445626@nixpkgs.nixlore.dev>
References: <445626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445626/commits/fb0d18407e8332744e4a682763ba34f8da9ae993
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use it and do not have the energy to fix bugs in the program

(cherry picked from commit e7f6c1c150be406bf5dab61472d88fc179f16755)
---
 pkgs/by-name/es/espanso/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index a74345c38be3..bf1a55c21f21 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -138,7 +138,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       kimat
-      pyrox0
       n8henrie
     ];
     platforms = platforms.unix;

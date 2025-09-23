From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: remove self from maintainers list
Date: Tue, 23 Sep 2025 19:17:46 +0000
Message-ID: <445620.patch.e7f6c1c150be@nixpkgs.nixlore.dev>
In-Reply-To: <445620@nixpkgs.nixlore.dev>
References: <445620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445620/commits/e7f6c1c150be406bf5dab61472d88fc179f16755
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use it and do not have the energy to fix bugs in the program
---
 pkgs/by-name/es/espanso/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 6c97b4b17f6b..b72fdae546d4 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -140,7 +140,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       kimat
-      pyrox0
       n8henrie
     ];
     platforms = platforms.unix;

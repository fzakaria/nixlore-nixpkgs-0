From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] adminneo: Remove johnrtitor as maintainer
Date: Sun, 28 Sep 2025 21:48:55 +0000
Message-ID: <447014.patch.e898cee093f2@nixpkgs.nixlore.dev>
In-Reply-To: <447014@nixpkgs.nixlore.dev>
References: <447014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447014/commits/e898cee093f21e70f55c5eeeef3b6872fe204fe0
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminneo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index 8d941914a93b..962d9c4ecb07 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -57,7 +57,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       gpl2Only
     ];
     maintainers = with lib.maintainers; [
-      johnrtitor
       Necoro
     ];
     platforms = lib.platforms.all;

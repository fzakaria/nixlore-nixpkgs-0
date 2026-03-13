From: =?utf-8?q?Korkut_Karde=C5=9Fseven?= <148012191+KorkutKardes7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wire-desktop: remove toonn from maintainers As requested in #499529
Date: Fri, 13 Mar 2026 11:40:50 +0000
Message-ID: <499529.patch.d82df5528a04@nixpkgs.nixlore.dev>
In-Reply-To: <499529@nixpkgs.nixlore.dev>
References: <499529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499529/commits/d82df5528a04c083543644b24905e2c2a3574bd9
X-GitHub-Login: KorkutKardes7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index f430c998cec8..3d6091263bb9 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -189,7 +189,6 @@ stdenv.mkDerivation (finalAttrs: {
       arianvp
       ern775
       korkutkardes7
-      toonn
     ];
     platforms = [
       "x86_64-linux"

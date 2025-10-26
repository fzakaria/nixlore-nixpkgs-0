From: "Michi" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] superTuxKart: update license from gpl2Plus to gpl3Plus
Date: Sun, 26 Oct 2025 13:41:35 +0000
Message-ID: <455861.patch.8d614300ab97@nixpkgs.nixlore.dev>
In-Reply-To: <455861@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861/commits/8d614300ab97ecdb0deef916ebd26cf1f9b70933
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source code is licensed under GPLv3 or later.
This was changed upstream at Nov 23, 2018 [here](https://github.com/supertuxkart/stk-code/commit/06952bfd524ce368e12e62aadcc8546b0786051c),
but wasn't updated here in nixpkgs, until now.

The game assets are released under a mixture of licenses and noted in their respective 'licenses.txt' files.
---
 pkgs/by-name/su/superTuxKart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
index 5b4cf6f8f577..2cb36b616e19 100644
--- a/pkgs/by-name/su/superTuxKart/package.nix
+++ b/pkgs/by-name/su/superTuxKart/package.nix
@@ -170,7 +170,7 @@ stdenv.mkDerivation rec {
       Kart.
     '';
     homepage = "https://supertuxkart.net/";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       peterhoeg
     ];

From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jameica: drop myself from maintainers
Date: Thu, 11 Dec 2025 18:37:52 +0000
Message-ID: <469941.patch.f2e44686673f@nixpkgs.nixlore.dev>
In-Reply-To: <469941@nixpkgs.nixlore.dev>
References: <469941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469941/commits/f2e44686673fd26b7de65f1cdfb14d5ebac58677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been using jameica for a while now.
---
 pkgs/by-name/ja/jameica/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
index 88300186770b..b32d1573ac61 100644
--- a/pkgs/by-name/ja/jameica/package.nix
+++ b/pkgs/by-name/ja/jameica/package.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      flokli
       r3dl3g
     ];
     mainProgram = "jameica";

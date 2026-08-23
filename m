From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: remove inactive maintainer
Date: Sun, 23 Aug 2026 23:21:16 +0000
Message-ID: <555889.patch.06adfcd61b7f@nixpkgs.nixlore.dev>
In-Reply-To: <555889@nixpkgs.nixlore.dev>
References: <555889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555889/commits/06adfcd61b7f3ada256befd457c932caa9904d47
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs interaction for FlafyDev was on 2026-03-13:
https://github.com/NixOS/nixpkgs/pull/499368#issuecomment-4056323048
---
 pkgs/by-name/ve/vencord/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 1611168efcb4..c2ac71ef129f 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       _4evy
-      FlafyDev
       Gliczy
       NotAShelf
       Scrumplex

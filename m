From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] sparrow: add eymeric as maintainer
Date: Tue, 08 Sep 2026 02:20:17 +0000
Message-ID: <561128.patch.9f4716f2fd5e@nixpkgs.nixlore.dev>
In-Reply-To: <561128@nixpkgs.nixlore.dev>
References: <561128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561128/commits/9f4716f2fd5e9708568ce44b2bfd97e6cc7d0262
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit da113fc8755e0fd02498bebe97b363ed37747d99)
---
 pkgs/by-name/sp/sparrow/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 08fce8ce298d..158d72ebbe6d 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -313,6 +313,7 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       msgilligan
+      eymeric
     ];
     platforms = [
       "x86_64-linux"

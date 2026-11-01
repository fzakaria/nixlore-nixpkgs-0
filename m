From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] sparrow: add eymeric as maintainer
Date: Sun, 01 Nov 2026 20:10:37 +0000
Message-ID: <581908.patch.de72fcebcefc@nixpkgs.nixlore.dev>
In-Reply-To: <581908@nixpkgs.nixlore.dev>
References: <581908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581908/commits/de72fcebcefce642634feeb94d3c345e463851c8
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

From: "Katsumi Takeuchi" <contact@hibi.day>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blesh: add hibiday as maintainer
Date: Wed, 10 Jun 2026 15:29:13 +0000
Message-ID: <530401.patch.731a3d5565ee@nixpkgs.nixlore.dev>
In-Reply-To: <530401@nixpkgs.nixlore.dev>
References: <530401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530401/commits/731a3d5565ee31a2dcd91e1d33950e3d36febc47
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blesh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index 0a6cbbe79977..3fa018822f68 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -63,6 +63,7 @@ stdenvNoCC.mkDerivation {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       aiotter
+      hibiday
       matthiasbeyer
     ];
     platforms = lib.platforms.unix;

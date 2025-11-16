From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tuxguitar: update license
Date: Sun, 16 Nov 2025 14:25:23 +0000
Message-ID: <462254.patch.b89ec13fda8b@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254/commits/b89ec13fda8b2c867cbfaba54ae37cebbb51a6a4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based upon GitHub license file:

https://raw.githubusercontent.com/helge17/tuxguitar/1.6.6/LICENSE

Co-Authored-By: Mio <mio@mio19.uk>
---
 pkgs/by-name/tu/tuxguitar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
index 295f9087c631..6fcf73980277 100644
--- a/pkgs/by-name/tu/tuxguitar/package.nix
+++ b/pkgs/by-name/tu/tuxguitar/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/helge17/tuxguitar";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ ardumont ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "tuxguitar";

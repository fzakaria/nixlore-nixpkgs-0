From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg-server: add nick-linux to maintainers
Date: Wed, 10 Jun 2026 01:40:50 +0000
Message-ID: <530170.patch.55f97042c812@nixpkgs.nixlore.dev>
In-Reply-To: <530170@nixpkgs.nixlore.dev>
References: <530170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530170/commits/55f97042c81271f715582fb2a1339e45fd637499
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg-server/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 01e8f819be54..270f23950dbf 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -244,7 +244,9 @@ stdenv.mkDerivation (finalAttrs: {
       hpndSellVariantMitDisclaimerXserver # 1780-1793
     ];
     mainProgram = "X";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
     pkgConfigModules = [ "xorg-server" ];
     platforms = lib.platforms.unix;
   };

From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arphic-ukai: add ccicnce113424 as maintainer
Date: Thu, 22 Oct 2026 12:10:00 +0000
Message-ID: <577343.patch.3bc91d79bd71@nixpkgs.nixlore.dev>
In-Reply-To: <577343@nixpkgs.nixlore.dev>
References: <577343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577343/commits/3bc91d79bd71092959279faf6b69c3f4683599eb
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arphic-ukai/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arphic-ukai/package.nix b/pkgs/by-name/ar/arphic-ukai/package.nix
index f81cf01fb727..ec53366cda52 100644
--- a/pkgs/by-name/ar/arphic-ukai/package.nix
+++ b/pkgs/by-name/ar/arphic-ukai/package.nix
@@ -36,7 +36,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
 
     license = lib.licenses.arphicpl;
-    maintainers = [ lib.maintainers.changlinli ];
+    maintainers = with lib.maintainers; [
+      changlinli
+      ccicnce113424
+    ];
     platforms = lib.platforms.all;
   };
 }

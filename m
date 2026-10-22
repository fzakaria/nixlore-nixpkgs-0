From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arphic-uming: add ccicnce113424 as maintainer
Date: Thu, 22 Oct 2026 12:10:01 +0000
Message-ID: <577343.patch.6257848ceafd@nixpkgs.nixlore.dev>
In-Reply-To: <577343@nixpkgs.nixlore.dev>
References: <577343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577343/commits/6257848ceafd0a02b18ce3036afc653aa3648c1e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arphic-uming/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
index 88be7ada8cce..c9df26bd895a 100644
--- a/pkgs/by-name/ar/arphic-uming/package.nix
+++ b/pkgs/by-name/ar/arphic-uming/package.nix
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

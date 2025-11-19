From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rtl8192su-firmware: use hash instead of sha256
Date: Wed, 19 Nov 2025 13:08:43 +0000
Message-ID: <463179.patch.d02146d6339c@nixpkgs.nixlore.dev>
In-Reply-To: <463179@nixpkgs.nixlore.dev>
References: <463179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463179/commits/d02146d6339cead4f49f659632943f3f5ea69fd7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl8192su-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtl8192su-firmware/package.nix b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
index c137dc3189dd..351e5f48c543 100644
--- a/pkgs/by-name/rt/rtl8192su-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8192su-firmware/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation {
     owner = "chunkeey";
     repo = "rtl8192su";
     rev = "c00112c9a14133290fe30bd3b44e45196994cb1c";
-    sha256 = "0j3c35paapq1icmxq0mg7pm2xa2m69q7bkfmwgq99d682yr2cb5l";
+    hash = "sha256-tCwmshfItJTw49XNdXAyVagu6j2vAtwriwFfpW4ZbEg=";
   };
 
   dontBuild = true;

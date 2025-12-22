From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice-cn: fix network error
Date: Mon, 22 Dec 2025 02:02:27 +0000
Message-ID: <473137.patch.1f610bfc87d6@nixpkgs.nixlore.dev>
In-Reply-To: <473137@nixpkgs.nixlore.dev>
References: <473137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473137/commits/1f610bfc87d6417e183a21883af6520b03c5e76f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-cn/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index 0ac059754cbb..e2e05298aaa6 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -138,7 +138,6 @@ else
       libjpeg
       libtool
       libxkbcommon
-      nss
       nspr
       udev
       gtk3
@@ -170,7 +169,7 @@ else
       rm -rf usr/share/{fonts,locale}
       rm -f usr/bin/misc
       rm -rf opt/kingsoft/wps-office/{desktops,INSTALL}
-      rm -f opt/kingsoft/wps-office/office6/lib{peony-wpsprint-menu-plugin,bz2,jpeg,stdc++,gcc_s,odbc*,nss*,dbus-1}.so*
+      rm -f opt/kingsoft/wps-office/office6/lib{peony-wpsprint-menu-plugin,bz2,jpeg,stdc++,gcc_s,odbc*,dbus-1}.so*
     '';
 
     installPhase = ''

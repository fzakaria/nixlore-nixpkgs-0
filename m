From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libnl-tiny: correct license to GPLv2
Date: Sat, 30 Aug 2025 02:19:01 +0000
Message-ID: <438485.patch.b0648f7ff58f@nixpkgs.nixlore.dev>
In-Reply-To: <438485@nixpkgs.nixlore.dev>
References: <438485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438485/commits/b0648f7ff58fd9832eaa105a3b22f0a127203748
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnl-tiny/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnl-tiny/package.nix b/pkgs/by-name/li/libnl-tiny/package.nix
index 84d9210328e6..9e4e635715bc 100644
--- a/pkgs/by-name/li/libnl-tiny/package.nix
+++ b/pkgs/by-name/li/libnl-tiny/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Tiny OpenWrt fork of libnl";
     homepage = "https://git.openwrt.org/?p=project/libnl-tiny.git;a=summary";
-    license = licenses.isc;
+    license = licenses.gpl2Only;
     maintainers = with maintainers; [ mkg20001 ];
     platforms = platforms.linux;
   };

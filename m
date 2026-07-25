From: "Maxim Skokov" <skokov.m020709@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubus: unstable-202-10-17 -> 0-unstable-2025-10-17
Date: Sat, 25 Jul 2026 16:34:16 +0000
Message-ID: <545667.patch.c66a333e1ee0@nixpkgs.nixlore.dev>
In-Reply-To: <545667@nixpkgs.nixlore.dev>
References: <545667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545667/commits/c66a333e1ee03d9948895262eb98be615d78e0ac
X-GitHub-Login: maxskokov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pinned revision 60e04048a0e2f3e33651c19e62861b41be4c290f was committed
on 2025-10-17, but the version string dropped a digit from the year.

Also adopt the `0-unstable-<date>` convention already used by the sibling
packages libubox (0-unstable-2025-10-14) and ustream-ssl
(0-unstable-2025-10-03), so that version comparisons order correctly
against any future tagged release.
---
 pkgs/by-name/ub/ubus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ub/ubus/package.nix b/pkgs/by-name/ub/ubus/package.nix
index 387d362ee93c..d64e5688da27 100644
--- a/pkgs/by-name/ub/ubus/package.nix
+++ b/pkgs/by-name/ub/ubus/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "ubus";
-  version = "unstable-202-10-17";
+  version = "0-unstable-2025-10-17";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/ubus.git";

From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.8.4 -> 8.8.6
Date: Thu, 10 Dec 2026 12:14:26 +0000
Message-ID: <600320.patch.ccdb27fea7f3@nixpkgs.nixlore.dev>
In-Reply-To: <600320@nixpkgs.nixlore.dev>
References: <600320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600320/commits/ccdb27fea7f3c928bd28f68d6f40e7e746f0d88a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.8.6

diff: https://github.com/redis/redis/compare/8.8.4...8.8.6
---
 dump.rdb                          | Bin 0 -> 89 bytes
 pkgs/by-name/re/redis/package.nix |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)
 create mode 100644 dump.rdb

diff --git a/dump.rdb b/dump.rdb
new file mode 100644
index 0000000000000000000000000000000000000000..991efcbf8c52767cfcc063ea49282ebaf59e5046
GIT binary patch
literal 89
zcmWG@^zn9$G_WxI#Z{J=lbu?rTb5eHYN=<WXY`A!C^aRsST`xNr1*ftFV^Ie%-qyN
t0T(5+e{qx+r>5xUrsf_h$QNYz#gUkwrkj*loO*!aznI?TJK{Y`3INRRB1ixL

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 7446d32a7839..4accc5cf9797 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.8.4";
+  version = "8.8.6";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-VKIBSFx5cwTQ+kiPih8FIbjqUjQjYEapnY+9wi+8wDE=";
+    hash = "sha256-24O5Prs/WV5OIrOoKSHAXYpMGj1usGpvT+Nn8was4x0=";
   };
 
   patches = lib.optional useSystemJemalloc (fetchpatch2 {

From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libubox: 2024-12-19 -> 2025-07-23
Date: Sat, 30 Aug 2025 02:14:19 +0000
Message-ID: <438481.patch.0ec79da0b9e5@nixpkgs.nixlore.dev>
In-Reply-To: <438481@nixpkgs.nixlore.dev>
References: <438481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438481/commits/0ec79da0b9e590cc415d016799146a0d7c265319
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libubox/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libubox/default.nix b/pkgs/development/libraries/libubox/default.nix
index f186fbc82412..86aef1036258 100644
--- a/pkgs/development/libraries/libubox/default.nix
+++ b/pkgs/development/libraries/libubox/default.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation {
   pname = "libubox";
-  version = "0-unstable-2024-12-19";
+  version = "0-unstable-2025-07-23";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/libubox.git";
-    rev = "3868f47c8f6c6570e62a3cdf8a7f26ffb1a67e6a";
-    hash = "sha256-rACcvyMhksw5A+Tkn6XiTqz1DHK23YKRHL7j3CEccr4=";
+    rev = "49056d178f42da98048a5d4c23f83a6f6bc6dd80";
+    hash = "sha256-sk5r18M0hJ+8CrC2G/rb+XqUmUGer2VBrVbuReHj1dM=";
   };
 
   cmakeFlags = [
@@ -56,6 +56,7 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       fpletz
       mkg20001
+      dvn0
     ];
     mainProgram = "jshn";
     platforms = platforms.all;

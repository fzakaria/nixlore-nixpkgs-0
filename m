From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: drop magenbluten
Date: Thu, 06 Nov 2025 10:09:40 +0000
Message-ID: <459104.patch.3a114bc9d1dd@nixpkgs.nixlore.dev>
In-Reply-To: <459104@nixpkgs.nixlore.dev>
References: <459104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459104/commits/3a114bc9d1dde118abfaa22f4df1ea15e46312cd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2020.
---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/dp/dpdk/package.nix     | 1 -
 pkgs/by-name/ro/rocksdb/package.nix  | 1 -
 pkgs/by-name/su/suricata/package.nix | 1 -
 4 files changed, 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abcd1a758aa5..15638ec5efa7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15585,12 +15585,6 @@
     githubId = 1433367;
     name = "Marc Fontaine";
   };
-  magenbluten = {
-    email = "magenbluten@codemonkey.cc";
-    github = "magenbluten";
-    githubId = 1140462;
-    name = "magenbluten";
-  };
   magicquark = {
     name = "magicquark";
     github = "magicquark";
diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 74c2b4a34cd1..9cb1ea784814 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      magenbluten
       orivej
       mic92
       zhaofengli
diff --git a/pkgs/by-name/ro/rocksdb/package.nix b/pkgs/by-name/ro/rocksdb/package.nix
index 76a2bec91d6f..afe4605818ea 100644
--- a/pkgs/by-name/ro/rocksdb/package.nix
+++ b/pkgs/by-name/ro/rocksdb/package.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = platforms.all;
     maintainers = with maintainers; [
       adev
-      magenbluten
     ];
   };
 })
diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index ddd22c90bcfd..4c9e62277e50 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -174,6 +174,5 @@ stdenv.mkDerivation rec {
     homepage = "https://suricata.io";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ magenbluten ];
   };
 }

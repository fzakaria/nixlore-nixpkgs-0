From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoneminder: migrate to pcre2
Date: Fri, 29 May 2026 22:32:27 +0000
Message-ID: <525753.patch.ee789afb8310@nixpkgs.nixlore.dev>
In-Reply-To: <525753@nixpkgs.nixlore.dev>
References: <525753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525753/commits/ee789afb831068d2dd8484f45ddff2f6ad86e7b2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoneminder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index a2eb9719205e..1339d09f18f6 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -15,7 +15,7 @@
   mp4v2,
   libmysqlclient,
   mariadb,
-  pcre,
+  pcre2,
   perl,
   perlPackages,
   polkit,
@@ -171,7 +171,7 @@ stdenv.mkDerivation rec {
     mp4v2
     libmysqlclient
     mariadb
-    pcre
+    pcre2
     perl
     polkit
     x264

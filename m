From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmilter: 8.18.1 -> 8.18.2
Date: Sun, 28 Dec 2025 00:58:03 +0000
Message-ID: <474686.patch.8e8da8767a74@nixpkgs.nixlore.dev>
In-Reply-To: <474686@nixpkgs.nixlore.dev>
References: <474686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474686/commits/8e8da8767a7411c74cdad741b9580bbe92752140
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmilter/package.nix b/pkgs/by-name/li/libmilter/package.nix
index 471d7e6bf3b5..6a9addcb8e24 100644
--- a/pkgs/by-name/li/libmilter/package.nix
+++ b/pkgs/by-name/li/libmilter/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libmilter";
-  version = "8.18.1";
+  version = "8.18.2";
 
   src = fetchurl {
     url = "ftp://ftp.sendmail.org/pub/sendmail/sendmail.${version}.tar.gz";
-    sha256 = "sha256-y/HzCcOOSAb3zz6tJCYPF9H+j7YyVtE+2zzdGgmPB3A=";
+    sha256 = "sha256-GghfqorOUs/94vXpvGEb21+BSByqq/RvBDe3GcoInS8=";
   };
 
   buildPhase = ''

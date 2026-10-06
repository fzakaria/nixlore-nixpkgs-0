From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreswan: 5.3.2 -> 5.3.3
Date: Tue, 06 Oct 2026 20:28:46 +0000
Message-ID: <571036.patch.6d04a85028bd@nixpkgs.nixlore.dev>
In-Reply-To: <571036@nixpkgs.nixlore.dev>
References: <571036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571036/commits/6d04a85028bd3e9e58207932635b5f869056ecdf
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: master is already at 5.4
---
 pkgs/by-name/li/libreswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index ae17e04d0078..c37c3c58b74e 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -51,11 +51,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libreswan";
-  version = "5.3.2";
+  version = "5.3.3";
 
   src = fetchurl {
     url = "https://download.libreswan.org/libreswan-${version}.tar.gz";
-    hash = "sha256-+5GK+gu5K9BDDB2oYe+AaIZNJdchMN8MYweh+dp2EIg=";
+    hash = "sha256-v1q7QgIbXBvnqgUyMWOTyY2xeUGg9dr78DDGNxLdCvg=";
   };
 
   strictDeps = true;

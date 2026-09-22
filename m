From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegexiforient: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:44:22 +0000
Message-ID: <565844.patch.4b0e22370767@nixpkgs.nixlore.dev>
In-Reply-To: <565844@nixpkgs.nixlore.dev>
References: <565844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565844/commits/4b0e22370767c1dfea3daa74bf27c06d6def2c75
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/jp/jpegexiforient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jp/jpegexiforient/package.nix b/pkgs/by-name/jp/jpegexiforient/package.nix
index fa3a998729e9..af118e0bc49f 100644
--- a/pkgs/by-name/jp/jpegexiforient/package.nix
+++ b/pkgs/by-name/jp/jpegexiforient/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenv.mkDerivation {
   pname = "jpegexiforient";
-  version = "unstable-2002-02-17";
+  version = "0-unstable-2002-02-17";
   src = fetchurl {
     url = "http://sylvana.net/jpegcrop/jpegexiforient.c";
     sha256 = "1v0f42cvs0397g9v46p294ldgxwbp285npg6npgnlnvapk6nzh5s";

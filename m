From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffiReal: 3.8.0 -> 3.8.1
Date: Mon, 16 Nov 2026 00:37:27 +0000
Message-ID: <588820.patch.ebb9ad1ed409@nixpkgs.nixlore.dev>
In-Reply-To: <588820@nixpkgs.nixlore.dev>
References: <588820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588820/commits/ebb9ad1ed409a6dd24235a3bbc4896663105bba5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libffiReal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libffiReal/package.nix b/pkgs/by-name/li/libffiReal/package.nix
index 89031a595b68..097f8a26e1f5 100644
--- a/pkgs/by-name/li/libffiReal/package.nix
+++ b/pkgs/by-name/li/libffiReal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libffi";
-  version = "3.8.0";
+  version = "3.8.1";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/libffi/libffi/releases/download/v${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-faPi2aFx6woDj1kuytP/K7JVDzSW2Hs7Ka0M9EMMDbQ=";
+    hash = "sha256-geh5wJTMXsMYbEhRDGOFrGs+hmGS6Lxxo1JFcDdX7kA=";
   };
 
   # Note: this package is used for bootstrapping fetchurl, and thus

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marvin: 26.1.1 -> 26.1.4
Date: Mon, 19 Oct 2026 13:29:23 +0000
Message-ID: <576002.patch.67a85ff9e320@nixpkgs.nixlore.dev>
In-Reply-To: <576002@nixpkgs.nixlore.dev>
References: <576002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576002/commits/67a85ff9e3205ebb9372d22752c758fd3fba52ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marvin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index b28b0d12b8c9..b3c40187e52f 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -20,12 +20,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "marvin";
-  version = "26.1.1";
+  version = "26.1.4";
 
   src = fetchurl {
     name = "marvin-${finalAttrs.version}.deb";
     url = "https://dl.chemaxon.com/marvin/${finalAttrs.version}/marvin_linux_${finalAttrs.version}.deb";
-    hash = "sha256-s52e/J6ohtUv5mSfEXaOGeC1FKkjwgFUH7wLSGqZRFM=";
+    hash = "sha256-fEbMF9ci4WfFWCvj5F35o9mKtaujVeyR17p+Fh0+zgc=";
   };
 
   nativeBuildInputs = [

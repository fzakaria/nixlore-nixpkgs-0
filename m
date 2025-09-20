From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] trx: use `linphonePackages`
Date: Sat, 20 Sep 2025 11:26:10 +0000
Message-ID: <444603.patch.e1f7d29ce36a@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603/commits/e1f7d29ce36a190826ec6281235b8a84ecac0a52
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trx/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trx/package.nix b/pkgs/by-name/tr/trx/package.nix
index 726b8e7615e7..2dcde72a0f6b 100644
--- a/pkgs/by-name/tr/trx/package.nix
+++ b/pkgs/by-name/tr/trx/package.nix
@@ -4,8 +4,7 @@
   fetchurl,
   alsa-lib,
   libopus,
-  ortp,
-  bctoolbox,
+  linphonePackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,8 +25,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     alsa-lib
     libopus
-    ortp
-    bctoolbox
+    linphonePackages.ortp
+    linphonePackages.bctoolbox
   ];
   makeFlags = [ "PREFIX=$(out)" ];
 

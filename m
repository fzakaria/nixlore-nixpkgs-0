From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] libfoundry: 1.1.1 -> 1.2.beta
Date: Thu, 03 Sep 2026 11:49:21 +0000
Message-ID: <559510.patch.fe02d66af0e3@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/fe02d66af0e33fc7244a34e67d5e81d9bc243e61
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/foundry/-/compare/1.1.1...1.2.beta
---
 pkgs/by-name/li/libfoundry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfoundry/package.nix b/pkgs/by-name/li/libfoundry/package.nix
index 81cab3fc6ec7..82aa9779e8e1 100644
--- a/pkgs/by-name/li/libfoundry/package.nix
+++ b/pkgs/by-name/li/libfoundry/package.nix
@@ -38,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfoundry${lib.optionalString withGtk "-gtk"}";
-  version = "1.1.1";
+  version = "1.2.beta";
 
   outputs = [
     "out"
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/foundry/${lib.versions.majorMinor finalAttrs.version}/foundry-${finalAttrs.version}.tar.xz";
-    hash = "sha256-RtsNZENsMTYRyv37TKDVzsK5e+fXpfG+fujQFQ1PJcg=";
+    hash = "sha256-XkYayf+EJUpGstiPsGVDgvRkrzqHmH8bZIRnXILcOJI=";
   };
 
   patches = [

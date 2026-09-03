From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] libfoundry: 1.2.beta -> 1.2.0
Date: Thu, 03 Sep 2026 11:49:51 +0000
Message-ID: <559510.patch.59eeacecd4c9@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/59eeacecd4c9014d4bd5e70a7e1e1edf56a01926
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/foundry/-/compare/1.2.beta...1.2.0
---
 pkgs/by-name/li/libfoundry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfoundry/package.nix b/pkgs/by-name/li/libfoundry/package.nix
index 82aa9779e8e1..abfe28362d61 100644
--- a/pkgs/by-name/li/libfoundry/package.nix
+++ b/pkgs/by-name/li/libfoundry/package.nix
@@ -38,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfoundry${lib.optionalString withGtk "-gtk"}";
-  version = "1.2.beta";
+  version = "1.2.0";
 
   outputs = [
     "out"
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/foundry/${lib.versions.majorMinor finalAttrs.version}/foundry-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XkYayf+EJUpGstiPsGVDgvRkrzqHmH8bZIRnXILcOJI=";
+    hash = "sha256-fIaqeQyJUga2aMnxjCGo9dIAeL2bJx+Yd2lNMelWSzQ=";
   };
 
   patches = [

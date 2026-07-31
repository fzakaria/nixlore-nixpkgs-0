From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] go-librespot: 0.7.4 -> 0.9.0
Date: Fri, 31 Jul 2026 10:02:23 +0000
Message-ID: <547702.patch.6bf83f2c948b@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/6bf83f2c948b2c1b2b32d08635bec85e00eae819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/devgianlu/go-librespot/compare/v0.7.4...v0.9.0
---
 pkgs/by-name/go/go-librespot/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
index a69b9b977f86..bf87402a161d 100644
--- a/pkgs/by-name/go/go-librespot/package.nix
+++ b/pkgs/by-name/go/go-librespot/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   flac,
   lib,
+  libmpg123,
   libogg,
   libvorbis,
   pkg-config,
@@ -12,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-librespot";
-  version = "0.7.4";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -20,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "devgianlu";
     repo = "go-librespot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TJQMfZRuWDu83QZeCU+EQ90WX6gT5+nXbYRIqfvXRp8=";
+    hash = "sha256-eslGEBJnx6mzmmhH+EW+ziDon/cSzbVUTR5HRaGqJrk=";
   };
 
-  vendorHash = "sha256-kCzzybOEP4Tp7OGFZBjIP1FgcQ9u+lgO3931gbaG9hA=";
+  vendorHash = "sha256-FOoW1SdTTB2u5EX/Pktld7mBZCEgF85H4KM+/1puWgg=";
 
   subPackages = [ "cmd/daemon" ];
 
@@ -31,6 +32,7 @@ buildGoModule (finalAttrs: {
 
   buildInputs = [
     flac
+    libmpg123
     libogg
     libvorbis
   ]

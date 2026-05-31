From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] libappimage: drop fuse input
Date: Sun, 31 May 2026 19:17:26 +0000
Message-ID: <526464.patch.993eaeed0589@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/993eaeed0589c38ecf5652a7e5f808dd1c8faadf
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't actually used.
---
 pkgs/by-name/li/libappimage/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
index 7000e59b4d19..40918ba36fa4 100644
--- a/pkgs/by-name/li/libappimage/package.nix
+++ b/pkgs/by-name/li/libappimage/package.nix
@@ -10,7 +10,6 @@
   pkg-config,
   boost,
   cairo,
-  fuse,
   glib,
   libarchive,
   librsvg,
@@ -80,7 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    fuse
     libarchive
     squashfuse
     xdg-utils-cxx

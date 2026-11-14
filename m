From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsl: remove libxslt from buildInputs
Date: Sat, 14 Nov 2026 14:36:14 +0000
Message-ID: <588203.patch.6e80a269ca76@nixpkgs.nixlore.dev>
In-Reply-To: <588203@nixpkgs.nixlore.dev>
References: <588203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588203/commits/6e80a269ca762dd1d191f5170fb1d34eadf7f068
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no change in package (cross or native) as confirmed by diffoscope.
Still uses libxslt for docs, that is okay for now.
---
 pkgs/by-name/li/libpsl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index 87c5bc3f80df..4c516cf49496 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libidn2
     libunistring
-    libxslt
   ];
 
   strictDeps = true;

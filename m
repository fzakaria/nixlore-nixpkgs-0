From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avbroot: remove unused function arg
Date: Thu, 26 Nov 2026 15:13:09 +0000
Message-ID: <593679.patch.0997c628cf3c@nixpkgs.nixlore.dev>
In-Reply-To: <593679@nixpkgs.nixlore.dev>
References: <593679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593679/commits/0997c628cf3c0712fa254c20f4eb2040196f1e80
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avbroot/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/av/avbroot/package.nix b/pkgs/by-name/av/avbroot/package.nix
index 131aecd1d2b6..d164470ada70 100644
--- a/pkgs/by-name/av/avbroot/package.nix
+++ b/pkgs/by-name/av/avbroot/package.nix
@@ -5,7 +5,6 @@
   pkg-config,
   protobuf,
   bzip2,
-  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {

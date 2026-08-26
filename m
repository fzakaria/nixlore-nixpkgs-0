From: "Rajveer Singh" <168363474+SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update pkgs/by-name/ni/nixbox/package.nix
Date: Wed, 26 Aug 2026 08:25:14 +0000
Message-ID: <556671.patch.d36ed3a65787@nixpkgs.nixlore.dev>
In-Reply-To: <556671@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671/commits/d36ed3a657874a073a3e5f6151316a2c9edd0049
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ni/nixbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index 3c8668193e98..4bb6224bc235 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -4,7 +4,7 @@
   fetchCrate,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nixbox";
   version = "0.2.0";
 

From: "Rajveer Singh" <168363474+SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/ni/nixbox/package.nix
Date: Wed, 26 Aug 2026 08:25:16 +0000
Message-ID: <556671.patch.e023da4e4440@nixpkgs.nixlore.dev>
In-Reply-To: <556671@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671/commits/e023da4e4440e6ce1d8cf52592148076bd066192
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ni/nixbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index 8307ca9fd647..bcce4d1d057c 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -32,4 +32,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nixbox";
     platforms = lib.platforms.linux;
   };
-}
+})

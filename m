From: "Rajveer Singh" <168363474+SINGH-RAJVEER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/by-name/ni/nixbox/package.nix
Date: Wed, 26 Aug 2026 08:25:17 +0000
Message-ID: <556671.patch.0cfd4af88a63@nixpkgs.nixlore.dev>
In-Reply-To: <556671@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671/commits/0cfd4af88a63403d088c69fc7ba34efe429fdc7d
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ni/nixbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index bcce4d1d057c..ab9c57e12642 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -9,7 +9,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.2.0";
 
   src = fetchCrate {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-GrcVSok45XEv2JQikwoD/hJUW0pNuPW/DwxsacqKRYE=";
   };
 

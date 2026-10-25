From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] darling-dmg: mark broken due to fuse2 removal
Date: Sun, 25 Oct 2026 14:53:22 +0000
Message-ID: <578828.patch.d0e49569cda3@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/d0e49569cda3c447c8da6f4d4af5989cedea4f90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darling-dmg/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/darling-dmg/package.nix b/pkgs/by-name/da/darling-dmg/package.nix
index 9f5654adea22..167550c07dab 100644
--- a/pkgs/by-name/da/darling-dmg/package.nix
+++ b/pkgs/by-name/da/darling-dmg/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation {
   };
 
   meta = {
+    broken = true; # stuck on fuse2
     homepage = "https://www.darlinghq.org/";
     description = "FUSE module for .dmg files (containing an HFS+ filesystem)";
     mainProgram = "darling-dmg";

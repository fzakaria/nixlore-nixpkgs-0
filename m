From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] transgui: mark broken
Date: Fri, 13 Nov 2026 08:04:52 +0000
Message-ID: <587553.patch.81eecdfd0744@nixpkgs.nixlore.dev>
In-Reply-To: <587553@nixpkgs.nixlore.dev>
References: <587553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587553/commits/81eecdfd074494fe81c591bb6e4f743c21915979
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transgui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/transgui/package.nix b/pkgs/by-name/tr/transgui/package.nix
index fa477b1c786b..57613cf4d7f5 100644
--- a/pkgs/by-name/tr/transgui/package.nix
+++ b/pkgs/by-name/tr/transgui/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
+    broken = true; # lazarus is now gtk3, transgui is not. Upstream has a migration in the works.
     description = "Cross platform front-end for the Transmission BitTorrent client";
     homepage = "https://sourceforge.net/p/transgui";
     license = lib.licenses.gpl2Plus;

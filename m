From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otf2bdf: 3.1 -> 3.1_p1
Date: Fri, 22 Aug 2025 00:58:33 +0000
Message-ID: <435730.patch.d6b84fedd13e@nixpkgs.nixlore.dev>
In-Reply-To: <435730@nixpkgs.nixlore.dev>
References: <435730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435730/commits/d6b84fedd13ec0e0aaeddf493ba433e883c3354e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otf2bdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/otf2bdf/package.nix b/pkgs/by-name/ot/otf2bdf/package.nix
index 110d81383845..de2c1800726b 100644
--- a/pkgs/by-name/ot/otf2bdf/package.nix
+++ b/pkgs/by-name/ot/otf2bdf/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "otf2bdf";
-  version = "3.1";
+  version = "3.1_p1";
 
   # Original site http://sofia.nmsu.edu/~mleisher/Software/otf2bdf/ unreachable,
   # This is a mirror.
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "jirutka";
     repo = "otf2bdf";
     rev = "v${version}";
-    hash = "sha256-HK9ZrnwKhhYcBvSl+3RwFD7m/WSaPkGKX6utXnk5k+A=";
+    hash = "sha256-8z1uqUhUPK+fMW3PLkvF3eSlSJpo0x+6NQ6vYsEMqoM=";
   };
 
   buildInputs = [ freetype ];

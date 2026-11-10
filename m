From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pv: 1.12.0 -> 1.12.7
Date: Tue, 10 Nov 2026 00:53:50 +0000
Message-ID: <585813.patch.0770a30622d7@nixpkgs.nixlore.dev>
In-Reply-To: <585813@nixpkgs.nixlore.dev>
References: <585813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585813/commits/0770a30622d73947d5a20b07d6dec9e82a40a53f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pv/package.nix b/pkgs/by-name/pv/pv/package.nix
index 6de525e8df2e..0435efca3709 100644
--- a/pkgs/by-name/pv/pv/package.nix
+++ b/pkgs/by-name/pv/pv/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pv";
-  version = "1.12.0";
+  version = "1.12.7";
 
   src = fetchurl {
     url = "https://www.ivarch.com/programs/sources/pv-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Mf29tEnHFDzSloVnvvdZnp8DGVDmFY7nu3bkCuv2/7g=";
+    hash = "sha256-Uybtfule8YA5OQwLF4kawomFrHx6QjUHD6t2fB/je9g=";
   };
 
   # pv is used by syncoid (part of the sanoid package) by default

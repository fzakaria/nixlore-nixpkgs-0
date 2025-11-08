From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntl: 11.5.1 -> 11.6.0
Date: Sat, 08 Nov 2025 03:36:47 +0000
Message-ID: <459647.patch.eb8b38d707db@nixpkgs.nixlore.dev>
In-Reply-To: <459647@nixpkgs.nixlore.dev>
References: <459647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459647/commits/eb8b38d707dba02e2feb4894d669eebc17f0cca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntl/package.nix b/pkgs/by-name/nt/ntl/package.nix
index f52ac96c7fba..3e03275cd02e 100644
--- a/pkgs/by-name/nt/ntl/package.nix
+++ b/pkgs/by-name/nt/ntl/package.nix
@@ -15,11 +15,11 @@ assert withGf2x -> gf2x != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntl";
-  version = "11.5.1";
+  version = "11.6.0";
 
   src = fetchurl {
     url = "http://www.shoup.net/ntl/ntl-${finalAttrs.version}.tar.gz";
-    hash = "sha256-IQ0GwxMGy8bq9oFEU8Vsd22djo3zbXTrMG9qUj0caoo=";
+    hash = "sha256-vA75rOsHWmoGc6yNj0fV+EWMcv6AbkRo+9XT2v8FYYI=";
   };
 
   strictDeps = true;

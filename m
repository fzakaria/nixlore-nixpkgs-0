From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcove: 1.5.1 -> 1.7.2
Date: Mon, 13 Apr 2026 20:04:02 +0000
Message-ID: <509702.patch.39c125f5ac15@nixpkgs.nixlore.dev>
In-Reply-To: <509702@nixpkgs.nixlore.dev>
References: <509702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509702/commits/39c125f5ac15056e40fb4ddf21136e8f6b3ec5f4
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/henrikruscon/alcove-releases/releases/tag/1.7.2
---
 pkgs/by-name/al/alcove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alcove/package.nix b/pkgs/by-name/al/alcove/package.nix
index 8a1aa894c21b..309d49c52324 100644
--- a/pkgs/by-name/al/alcove/package.nix
+++ b/pkgs/by-name/al/alcove/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alcove";
-  version = "1.5.1";
+  version = "1.7.2";
 
   src = fetchurl {
     url = "https://github.com/henrikruscon/alcove-releases/releases/download/${finalAttrs.version}/Alcove.zip";
-    hash = "sha256-MhwtQDuDKP4vLPvOxSe9pY2W//dHplHlu6YvxfswNOg=";
+    hash = "sha256-gzV/BdLt0cl490cPHPK5Q6S4HRaHI/e4zcOdnM+MVYg=";
   };
 
   sourceRoot = ".";

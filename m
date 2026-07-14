From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrefresh: 1.1.0 -> 1.1.1
Date: Tue, 14 Jul 2026 19:30:45 +0000
Message-ID: <541917.patch.de1edee654a1@nixpkgs.nixlore.dev>
In-Reply-To: <541917@nixpkgs.nixlore.dev>
References: <541917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541917/commits/de1edee654a1e4d11038bb8535b1377fb4105d26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrefresh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrefresh/package.nix b/pkgs/by-name/xr/xrefresh/package.nix
index 11866c2ce5c8..7c513d27706e 100644
--- a/pkgs/by-name/xr/xrefresh/package.nix
+++ b/pkgs/by-name/xr/xrefresh/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xrefresh";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xrefresh-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ke1ZLV7ONaMCkATYxG8wAvkpcIcKlsEeOLr38RIri18=";
+    hash = "sha256-6UcEgTD2MA6L6GVzr48iW0hohPrBT8/gG9kTtB+nO9M=";
   };
 
   strictDeps = true;

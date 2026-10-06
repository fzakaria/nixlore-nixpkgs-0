From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] mmex: use lua5_5_compat
Date: Tue, 06 Oct 2026 00:30:05 +0000
Message-ID: <570680.patch.68f2052f7514@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/68f2052f7514d3e0048b9ea862902b3e90eaed95
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compatibility is necessary for the old math functions.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/mm/mmex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmex/package.nix b/pkgs/by-name/mm/mmex/package.nix
index 5dde256cfdb9..3de965df786e 100644
--- a/pkgs/by-name/mm/mmex/package.nix
+++ b/pkgs/by-name/mm/mmex/package.nix
@@ -14,7 +14,7 @@
   sqlite,
   wxwidgets_3_2,
   gtk3,
-  lua,
+  lua5_5_compat,
   wxsqlite3,
 }:
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     wxwidgets_3_2
     gtk3
-    lua
+    lua5_5_compat
     wxsqlite3
   ];
 

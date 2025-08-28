From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hopper: 5.18.0 -> 5.19.4
Date: Thu, 28 Aug 2025 20:04:46 +0000
Message-ID: <438010.patch.2ad81b79c58a@nixpkgs.nixlore.dev>
In-Reply-To: <438010@nixpkgs.nixlore.dev>
References: <438010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438010/commits/2ad81b79c58a286e072e5931df2ddd9291b51f83
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ea7916703286490d9cbef1e81d3d877a14e5db3)
---
 pkgs/development/tools/analysis/hopper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index 2f58352a5e38..79a504f6267e 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hopper";
-  version = "5.18.0";
+  version = "5.19.4";
   rev = "v4";
 
   src = fetchurl {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--referer"
       "https://www.hopperapp.com"
     ];
-    hash = "sha256-Z/Y+il5DTdssa2T0RDkDyco098o4JHKeLuwFUpJjgZ0=";
+    hash = "sha256-NYnMJK9F3YxspjriyiLM+vV1HpEunGvznOesQ/FpTl4=";
   };
 
   sourceRoot = ".";

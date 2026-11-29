From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightning: 26.06.10 -> 26.12rc2
Date: Sun, 29 Nov 2026 12:19:46 +0000
Message-ID: <595011.patch.bde1f5d42c17@nixpkgs.nixlore.dev>
In-Reply-To: <595011@nixpkgs.nixlore.dev>
References: <595011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595011/commits/bde1f5d42c17474c043df0a7bc58a23644304bea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clightning/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clightning/package.nix b/pkgs/by-name/cl/clightning/package.nix
index 1ceab005f7b8..7004225e7699 100644
--- a/pkgs/by-name/cl/clightning/package.nix
+++ b/pkgs/by-name/cl/clightning/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clightning";
-  version = "26.06.10";
+  version = "26.12rc2";
 
   src = fetchurl {
     url = "https://github.com/ElementsProject/lightning/releases/download/v${finalAttrs.version}/clightning-v${finalAttrs.version}.zip";
-    hash = "sha256-SRRWHm0QjazKAYPX5rOxwiTFgFl93Ls5cpnvWw/MMjA=";
+    hash = "sha256-MzlM6Oqm9DObdUkAuiIGiB0lLFrIB03KkSDnzGKzUx4=";
   };
 
   # Release archives can contain future-dated files (v26.06.10 used

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janusgraph: 1.1.0 -> 1.2.0
Date: Thu, 29 Oct 2026 02:39:15 +0000
Message-ID: <580352.patch.3978b5e1bc48@nixpkgs.nixlore.dev>
In-Reply-To: <580352@nixpkgs.nixlore.dev>
References: <580352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580352/commits/3978b5e1bc4892dfde8027c708f88c43f59f98d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janusgraph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/janusgraph/package.nix b/pkgs/by-name/ja/janusgraph/package.nix
index 1460a286a5cd..263f02c2a096 100644
--- a/pkgs/by-name/ja/janusgraph/package.nix
+++ b/pkgs/by-name/ja/janusgraph/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janusgraph";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchzip {
     url = "https://github.com/JanusGraph/janusgraph/releases/download/v${finalAttrs.version}/janusgraph-${finalAttrs.version}.zip";
-    sha256 = "sha256-gEtiY/FXNCtpVlohcTTuZ1V/EHr/trqYQKYUKy9wN4U=";
+    sha256 = "sha256-ygurRT0EBjErc+nvNSWdTxFTN+gp8PRS1PgFoHhhWRQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

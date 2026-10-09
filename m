From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plink2: 2.0.0-a.7.9 -> 2.0.0-b.1.0
Date: Fri, 09 Oct 2026 23:10:35 +0000
Message-ID: <572283.patch.cddaba026198@nixpkgs.nixlore.dev>
In-Reply-To: <572283@nixpkgs.nixlore.dev>
References: <572283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572283/commits/cddaba026198de03fdf68b8f24d1e388b5bb4bb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plink2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plink2/package.nix b/pkgs/by-name/pl/plink2/package.nix
index f46a193e8eec..d1585710206a 100644
--- a/pkgs/by-name/pl/plink2/package.nix
+++ b/pkgs/by-name/pl/plink2/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plink2";
-  version = "2.0.0-a.7.9";
+  version = "2.0.0-b.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "chrchang";
     repo = "plink-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HWa1mD++kIYI/BL3RYP06nBjvx4Fa+nS4neDOg+pTgg=";
+    hash = "sha256-fgaA8R6JefbI87NqAacMwXr8XBsvokz3VIXo54CywRc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/2.0/build_dynamic";

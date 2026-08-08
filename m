From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kulala-core: 0.30.0 -> 0.31.1
Date: Sat, 08 Aug 2026 04:22:10 +0000
Message-ID: <550384.patch.eb9dfccde164@nixpkgs.nixlore.dev>
In-Reply-To: <550384@nixpkgs.nixlore.dev>
References: <550384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550384/commits/eb9dfccde164034725cb24b099ff4100a5c16e38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kulala-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kulala-core/package.nix b/pkgs/by-name/ku/kulala-core/package.nix
index 9d5ca80b4dc9..d0c293c0a722 100644
--- a/pkgs/by-name/ku/kulala-core/package.nix
+++ b/pkgs/by-name/ku/kulala-core/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kulala-core";
-  version = "0.30.0";
+  version = "0.31.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "mistweaverco";
     repo = "kulala-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S/uO4tvYgO6/6vC8HTLJKSrXgyEagtns4jkUPeGoEo8=";
+    hash = "sha256-FpKwUOGWTLrXY5UUVitFw932IbRxHUf2NoMCuy/RhtQ=";
   };
 
   node_modules = stdenv.mkDerivation {

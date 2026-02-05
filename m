From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] odiff: 4.5.0 -> 4.5.1
Date: Thu, 05 Feb 2026 16:52:08 +0000
Message-ID: <487343.patch.69427c777cd7@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/69427c777cd75732935b6b615ba756d05184e576
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmtrKovalenko/odiff/compare/v4.5.0...v4.5.1
---
 pkgs/by-name/od/odiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odiff/package.nix b/pkgs/by-name/od/odiff/package.nix
index 96e67b409da8..886790314af8 100644
--- a/pkgs/by-name/od/odiff/package.nix
+++ b/pkgs/by-name/od/odiff/package.nix
@@ -14,7 +14,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odiff";
-  version = "4.5.0";
+  version = "4.5.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dmtrKovalenko";
     repo = "odiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kUkt1N21ZuaXBuMFSrQbHgX2ItvSt8CIM3sT4d4bv5c=";
+    hash = "sha256-mULV0wcGhNhZCfg+wdQR5zjEMJrdB2DF4+9fbJ259T0=";
   };
 
   zigDeps = zig.fetchDeps {

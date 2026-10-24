From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyzig: 2026_10_20 -> 2026_10_23
Date: Sat, 24 Oct 2026 05:34:03 +0000
Message-ID: <578176.patch.1e818abfa48d@nixpkgs.nixlore.dev>
In-Reply-To: <578176@nixpkgs.nixlore.dev>
References: <578176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578176/commits/1e818abfa48d5671ce4cbaac4f6648640a622833
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyzig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index 44c8ca521ff5..2be8a42f66e4 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -12,7 +12,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "anyzig";
-  version = "2026_10_20";
+  version = "2026_10_23";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marler8997";
     repo = "anyzig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pQbMU7fR5bVT4Tgxq6kR0/uRgW0EpSkyWyZVTUXsHgM=";
+    hash = "sha256-aB3XGcyCQStxY2KDFxhcfmG5EzaBCBQ1AzkMPmRQ39s=";
   };
 
   nativeBuildInputs = [ zig ];

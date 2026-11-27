From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rad-key: 0.2.2 -> 0.3.0
Date: Fri, 27 Nov 2026 15:07:43 +0000
Message-ID: <594218.patch.e808e57a73d2@nixpkgs.nixlore.dev>
In-Reply-To: <594218@nixpkgs.nixlore.dev>
References: <594218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594218/commits/e808e57a73d2898dedf28095e9d5b50879c84fa3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x/tree/CHANGELOG.md
---
 pkgs/by-name/ra/rad-key/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
index c65cd8bb9d73..d7ae170025d6 100644
--- a/pkgs/by-name/ra/rad-key/package.nix
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -13,7 +13,7 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rad-key";
-  version = "0.2.2";
+  version = "0.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     seed = "radicle.defelo.de";
     repo = "zFF3JpT1VrrsDYogDPtVZMHw6P4x";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-tHMq0nToYLg9YbcF8p5MTTTNaJK3GWuuA+bTd3qJHoU=";
+    hash = "sha256-0/6dc7UWV1QH1r4C1RzC/dBeJsikhq2i6o43TQnroX0=";
   };
 
   nativeBuildInputs = [ zig ];

From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: 1.106.0-66192 -> 1.109.0-67185
Date: Sun, 24 Aug 2025 20:16:20 +0000
Message-ID: <436567.patch.4ccbd5ccc56f@nixpkgs.nixlore.dev>
In-Reply-To: <436567@nixpkgs.nixlore.dev>
References: <436567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436567/commits/4ccbd5ccc56f82328133cf848e1986194d6f3354
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d06b6e8bda2f3fb5251fa2d7c399081932e1c76f)
---
 pkgs/by-name/ar/arc-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index 35d609920f94..8dcedf453eb2 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arc-browser";
-  version = "1.106.0-66192";
+  version = "1.109.0-67185";
 
   src = fetchurl {
     url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-AlM0wJ/2okrxw2ZpMPodlSVQaMMkBPf5iIN4bnMTaME=";
+    hash = "sha256-zVErRSKMd5xhIB5fyawBNEatenHnm+q7VLAE78PLkmY=";
   };
 
   nativeBuildInputs = [ undmg ];

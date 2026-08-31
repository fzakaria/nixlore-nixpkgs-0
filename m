From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracula-theme: 4.0.0-unstable-2026-05-21 -> 4.0.0-unstable-2026-08-24
Date: Mon, 31 Aug 2026 17:39:11 +0000
Message-ID: <558483.patch.403c1e35dcd4@nixpkgs.nixlore.dev>
In-Reply-To: <558483@nixpkgs.nixlore.dev>
References: <558483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558483/commits/403c1e35dcd41235c2719a0ef15c83c841e7700e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dracula-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
index 0ca9cedd91f0..98865263a467 100644
--- a/pkgs/by-name/dr/dracula-theme/package.nix
+++ b/pkgs/by-name/dr/dracula-theme/package.nix
@@ -10,7 +10,7 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "dracula-theme";
-  version = "4.0.0-unstable-2026-05-21";
+  version = "4.0.0-unstable-2026-08-24";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,8 +18,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "dracula";
     repo = "gtk";
-    rev = "81d0287950e8093dd8f8c753347763bce8588465";
-    hash = "sha256-gbotOIGG55oqQZZNDkc9s5fPXvJQr+YHqxt5ZWS5bF8=";
+    rev = "71640b9456110f3bac2130d0b387a3154a9fb4d2";
+    hash = "sha256-95Lfr4yiu7Yyff/pVgLCyKRX/btjdTASIqJ785XePG0=";
   };
 
   installPhase = ''

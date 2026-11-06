From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annapurna-sil: 2.100 -> 3.000
Date: Fri, 06 Nov 2026 12:43:23 +0000
Message-ID: <583999.patch.a1dc6505d4ab@nixpkgs.nixlore.dev>
In-Reply-To: <583999@nixpkgs.nixlore.dev>
References: <583999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583999/commits/a1dc6505d4ab936be78a8f8a971dbe4c49f15e9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annapurna-sil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/annapurna-sil/package.nix b/pkgs/by-name/an/annapurna-sil/package.nix
index d8fbe0f5247a..1ffff3c01647 100644
--- a/pkgs/by-name/an/annapurna-sil/package.nix
+++ b/pkgs/by-name/an/annapurna-sil/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "annapurna-sil";
-  version = "2.100";
+  version = "3.000";
 
   src = fetchzip {
     url = "https://software.sil.org/downloads/r/annapurna/AnnapurnaSIL-${finalAttrs.version}.zip";
-    hash = "sha256-TFaCchtd9SRGsU9r+m8QOvZfc7/FJxwclkSfbLwf6/4=";
+    hash = "sha256-UlUDerAJvur1txGtRt0EHqZJkR1p1ylxYpq6Dtu7YME=";
   };
 
   installPhase = ''

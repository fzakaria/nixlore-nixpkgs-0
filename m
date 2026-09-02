From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frame-media-converter: 0.33.0 -> 0.33.1
Date: Wed, 02 Sep 2026 18:15:15 +0000
Message-ID: <559230.patch.dcceb1bb27c9@nixpkgs.nixlore.dev>
In-Reply-To: <559230@nixpkgs.nixlore.dev>
References: <559230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559230/commits/dcceb1bb27c9bf659f7606616896881991302e63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frame-media-converter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frame-media-converter/package.nix b/pkgs/by-name/fr/frame-media-converter/package.nix
index a5e308a12ae7..634fac621ba7 100644
--- a/pkgs/by-name/fr/frame-media-converter/package.nix
+++ b/pkgs/by-name/fr/frame-media-converter/package.nix
@@ -25,7 +25,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "frame-media-converter";
-  version = "0.33.0";
+  version = "0.33.1";
 
   __structuredAttrs = true;
 
@@ -33,10 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "66HEX";
     repo = "frame";
     tag = finalAttrs.version;
-    hash = "sha256-Nz1ct+Hkc1f7llXT925gBwAivfz1QCpTJW1WzjratTI=";
+    hash = "sha256-oUJ6yiSZGrpdKra22H/nyLjDh9f6p9gOA9TeXjlDuRY=";
   };
 
-  cargoHash = "sha256-n1HlMAYHrHwZN+nxA5dgTghcrNaYKL3LLtphcc2Ty7U=";
+  cargoHash = "sha256-Rq2/CWxKN7HmmFtmt26CMfVwmwc4Wl2wnbvB9inVsHw=";
   cargoBuildFlags = cargoFlags;
   cargoTestFlags = cargoFlags;
 

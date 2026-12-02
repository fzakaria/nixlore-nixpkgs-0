From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: 1.39.0 -> 1.41.0
Date: Wed, 02 Dec 2026 13:27:16 +0000
Message-ID: <596604.patch.3ac5c5ee78ea@nixpkgs.nixlore.dev>
In-Reply-To: <596604@nixpkgs.nixlore.dev>
References: <596604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596604/commits/3ac5c5ee78eada77cc6af61b4d3cd7856ec9da13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
index 7a249538a466..862388adbb63 100644
--- a/pkgs/by-name/oa/oasdiff/package.nix
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oasdiff";
-  version = "1.39.0";
+  version = "1.41.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     owner = "oasdiff";
     repo = "oasdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5VJTtW5Fj+eM728bGiHcnB/KJ47Yo8oCU7LzaiAM+x8=";
+    hash = "sha256-gVFdW2KMC1aLgLCu2/onlPOBjCNfac48STiCQGHz3lE=";
   };
 
   vendorHash = "sha256-m3UkwtNVJNFXqhJ0iT1nqcGAA9vsXSQGqan6+cXCKCY=";

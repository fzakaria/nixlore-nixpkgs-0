From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: 1.37.0 -> 1.39.0
Date: Sun, 22 Nov 2026 17:18:43 +0000
Message-ID: <591786.patch.2a8de4783449@nixpkgs.nixlore.dev>
In-Reply-To: <591786@nixpkgs.nixlore.dev>
References: <591786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591786/commits/2a8de47834495a7b3ddfd41182d04dbebe558961
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
index ab8f359814b7..7a249538a466 100644
--- a/pkgs/by-name/oa/oasdiff/package.nix
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oasdiff";
-  version = "1.37.0";
+  version = "1.39.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "oasdiff";
     repo = "oasdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ay9bhSOVIGfO4FTyzldVPnfhAx4jLKsOmXcQMgEm6J4=";
+    hash = "sha256-5VJTtW5Fj+eM728bGiHcnB/KJ47Yo8oCU7LzaiAM+x8=";
   };
 
-  vendorHash = "sha256-tJQZkSqZtLeQ0exRgMYocSh6N/iexk5Lw0uEOhnIqsM=";
+  vendorHash = "sha256-m3UkwtNVJNFXqhJ0iT1nqcGAA9vsXSQGqan6+cXCKCY=";
 
   subPackages = [ "." ];
 

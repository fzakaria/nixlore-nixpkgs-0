From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blocky: 0.37.0 -> 0.38.0
Date: Sat, 05 Dec 2026 17:48:10 +0000
Message-ID: <598043.patch.1d490e6c1422@nixpkgs.nixlore.dev>
In-Reply-To: <598043@nixpkgs.nixlore.dev>
References: <598043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598043/commits/1d490e6c1422201f3a351fd1176ea5bc20832e5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8f5c1cd6ba8479e7518d3fa5c9452f12301abe2)
---
 pkgs/by-name/bl/blocky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blocky/package.nix b/pkgs/by-name/bl/blocky/package.nix
index 7313ee7ff235..6efd57f0c46b 100644
--- a/pkgs/by-name/bl/blocky/package.nix
+++ b/pkgs/by-name/bl/blocky/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "blocky";
-  version = "0.37.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "0xERR0R";
     repo = "blocky";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RLK5Bleu3TGEL1ti7R5kRVtUOCZfj9jOHnAbDRQ1Rsw=";
+    hash = "sha256-Yoedg9NfcXh8LBgyH3/StQpRcJ0jyg4K3s6UYUKGrDs=";
   };
 
   # needs network connection and fails at
   # https://github.com/0xERR0R/blocky/blob/development/resolver/upstream_resolver_test.go
   doCheck = false;
 
-  vendorHash = "sha256-LSlyRhhW6q4d7bahDJ5qF4H2ajzp+vWOAwxG+2JFqVY=";
+  vendorHash = "sha256-ChGbzXzI8GTOO2/1v/3X63zzENo3aHbNukGv/fRaCQM=";
 
   ldflags = [
     "-s"

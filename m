From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: 3000.21.0 -> 3000.22.0
Date: Wed, 25 Nov 2026 07:26:12 +0000
Message-ID: <592873.patch.4e31a6419001@nixpkgs.nixlore.dev>
In-Reply-To: <592873@nixpkgs.nixlore.dev>
References: <592873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592873/commits/4e31a641900134d21da83c8d6f2ed1f70ab4eb37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48eb178098376e6e1469205c93a603c65c4a1cbc)
---
 pkgs/by-name/ol/olivetin/3k.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin/3k.nix b/pkgs/by-name/ol/olivetin/3k.nix
index 93a00bdcef93..d481611572d8 100644
--- a/pkgs/by-name/ol/olivetin/3k.nix
+++ b/pkgs/by-name/ol/olivetin/3k.nix
@@ -16,18 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "olivetin";
-  version = "3000.21.0";
+  version = "3000.22.0";
 
   src = fetchFromGitHub {
     owner = "OliveTin";
     repo = "OliveTin";
     tag = finalAttrs.version;
-    hash = "sha256-oIAmOIWakkT3b/4HRQEtqPQyyNWDa8FQNLId6jZHv+0=";
+    hash = "sha256-UNPLfYzz0Ad3oUycl4r16YAd0Jj+mZVnKOxA4nf4hGI=";
   };
 
   modRoot = "service";
 
-  vendorHash = "sha256-cEa/UFsS7qYb2zfgnmq8xLnSHgDIpjmIdkIjNCyUOdA=";
+  vendorHash = "sha256-NYAEwN9k9DeXiU9yJySV+MsKa12H4DSDYHpBlaYMnAQ=";
 
   subPackages = [ "." ];
 
@@ -75,14 +75,14 @@ buildGoModule (finalAttrs: {
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-2a541ZT4JbrmuZ/mxBwgBGeUw2nQbv3GN31P0oGo0LU=";
+    outputHash = "sha256-4tdEtzcw81G1d8R8R1Y1VTZec+qQWJ9PN96Sh9tWGQU=";
   };
 
   webui = buildNpmPackage {
     pname = "olivetin-webui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-yL30aa5Ykzmc1WwemWDGSEmqR3IGrO1oGoTHjE2dM20=";
+    npmDepsHash = "sha256-2QPTOcvIsw80qdEA0awYDQxclvLQ/baspl5tXyTc0iM=";
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
 

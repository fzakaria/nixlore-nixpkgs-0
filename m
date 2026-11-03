From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] snipe-it: 8.8.1 -> 8.8.3
Date: Tue, 03 Nov 2026 22:50:48 +0000
Message-ID: <582862.patch.20698b45fe2e@nixpkgs.nixlore.dev>
In-Reply-To: <582862@nixpkgs.nixlore.dev>
References: <582862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582862/commits/20698b45fe2e5966f2d2d20724907fef12049d24
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3b863a390b1fcaf32fbec56bba571e071b162b9)
---
 pkgs/by-name/sn/snipe-it/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index e84786615ea2..4e8fc1275521 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,16 +12,16 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.8.1";
+  version = "8.8.3";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+MSyC6zCHaewI8rxCEIe4wqYcyIgrPTuLCFCot9Gi1M=";
+    hash = "sha256-OAfD2KVTk7kmw03AZfXoUkZJU0q8C0qb+ZsLwl2AJ6A=";
   };
 
-  vendorHash = "sha256-i+cvAMsMptwZU2qDw4Qq+2KXWJIAVUAH1njVn2debdw=";
+  vendorHash = "sha256-0WYX8pru5dzrdQIGCbXFoRnVbMcjnx4YhFCwbFWkfwo=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"

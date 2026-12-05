From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nezha: 2.7.0 -> 2.8.2
Date: Sat, 05 Dec 2026 03:31:11 +0000
Message-ID: <597782.patch.32d786ab5cee@nixpkgs.nixlore.dev>
In-Reply-To: <597782@nixpkgs.nixlore.dev>
References: <597782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597782/commits/32d786ab5ceeed22183c72cf692c5e0cd6255fb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nezhahq/nezha/releases/tag/v2.8.2
(cherry picked from commit b59d056501653a045f10270dc48d704ba8360b3d)
---
 pkgs/by-name/ne/nezha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index 73fc42ed64ce..67e91c51fc0e 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -49,13 +49,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nezha";
-  version = "2.7.0";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8rN4wf8bvDCQ6GsEW2QSPw1OKcDbvfp4E3BYjJCJjjI=";
+    hash = "sha256-m8krCSFvsP24UXPvNvRpylbfogRr6Bc+4qmk32b5Tb0=";
   };
 
   proxyVendor = true;
@@ -95,7 +95,7 @@ buildGoModule (finalAttrs: {
     GOROOT=''${GOROOT-$(go env GOROOT)} swag init --pd -d cmd/dashboard -g main.go -o cmd/dashboard/docs
   '';
 
-  vendorHash = "sha256-NpGdVymENUkxW1N3BQGdVPGbp/snMOf22khQ6xEsNuk=";
+  vendorHash = "sha256-eZshu/Q9kyqlPrwA+y0ixaWerBl3JbgqQPmEbsSErZM=";
 
   ldflags = [
     "-s"

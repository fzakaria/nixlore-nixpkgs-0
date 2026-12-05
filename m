From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: 3000.22.0 -> 3000.24.0
Date: Sat, 05 Dec 2026 05:25:54 +0000
Message-ID: <597807.patch.109167066fe6@nixpkgs.nixlore.dev>
In-Reply-To: <597807@nixpkgs.nixlore.dev>
References: <597807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597807/commits/109167066fe62b135f79bc71ef47649257eaab2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d88d4a89170237f6c4e351b8bedceb60ab276f0)
---
 pkgs/by-name/ol/olivetin-3k/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin-3k/package.nix b/pkgs/by-name/ol/olivetin-3k/package.nix
index da88e93f760b..25d5a594840b 100644
--- a/pkgs/by-name/ol/olivetin-3k/package.nix
+++ b/pkgs/by-name/ol/olivetin-3k/package.nix
@@ -16,18 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "olivetin";
-  version = "3000.22.0";
+  version = "3000.24.0";
 
   src = fetchFromGitHub {
     owner = "OliveTin";
     repo = "OliveTin";
     tag = finalAttrs.version;
-    hash = "sha256-UNPLfYzz0Ad3oUycl4r16YAd0Jj+mZVnKOxA4nf4hGI=";
+    hash = "sha256-bJoYVlHC4b78XDOkuX5DSV1UboeNZwPV0hQ4OQRkt2k=";
   };
 
   modRoot = "service";
 
-  vendorHash = "sha256-NYAEwN9k9DeXiU9yJySV+MsKa12H4DSDYHpBlaYMnAQ=";
+  vendorHash = "sha256-1M2n3pQpSH9lw93iTOMN5vh0aVZgXn34QLHzAaQE/Wk=";
 
   subPackages = [ "." ];
 
@@ -75,14 +75,14 @@ buildGoModule (finalAttrs: {
     '';
 
     outputHashMode = "recursive";
-    outputHash = "sha256-4tdEtzcw81G1d8R8R1Y1VTZec+qQWJ9PN96Sh9tWGQU=";
+    outputHash = "sha256-0RVDVeQeiZG3D34VQCir8mfSYqVEqxjlJP8eHM4OCbs=";
   };
 
   webui = buildNpmPackage {
     pname = "olivetin-webui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-2QPTOcvIsw80qdEA0awYDQxclvLQ/baspl5tXyTc0iM=";
+    npmDepsHash = "sha256-cQv6XPJDzcLhvWpvFi8JUwrprenRX1hpQ2FMVzRu4GI=";
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
 

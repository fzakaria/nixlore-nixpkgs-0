From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.np2kai: 0-unstable-2026-08-24 -> 0-unstable-2026-09-05
Date: Fri, 11 Sep 2026 17:08:36 +0000
Message-ID: <562343.patch.a139c58ffe9a@nixpkgs.nixlore.dev>
In-Reply-To: <562343@nixpkgs.nixlore.dev>
References: <562343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562343/commits/a139c58ffe9af84eb72e4f343245047bff315e9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/np2kai.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
index 8686bdb93216..e4b2e9c8f97d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/np2kai.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "0-unstable-2026-08-24";
+  version = "0-unstable-2026-09-05";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "d1a40352e24f943a91966c48211c92e6eb07f3a5";
-    hash = "sha256-3uAXxdaymzDY98eUqZij7YdCjfE5ob9Ug1dNwUUHxIo=";
+    rev = "5939e0c6d5985c4c08fc70f289a83290e5d3e6f7";
+    hash = "sha256-b7l/0V9+Wb7ytVCq9oNESLqbZTKJGaICT8A4v/YMXEA=";
     fetchSubmodules = true;
   };
 

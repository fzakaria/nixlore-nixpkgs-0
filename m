From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.42.3 -> 2.42.5
Date: Sun, 18 Oct 2026 02:40:52 +0000
Message-ID: <575470.patch.1af96d0bc897@nixpkgs.nixlore.dev>
In-Reply-To: <575470@nixpkgs.nixlore.dev>
References: <575470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575470/commits/1af96d0bc89718ab759d780956b87a75934b8b4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 95023c2387b6f6971ddef3821a1304a730c1b2a4)
---
 pkgs/by-name/su/sub-store/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index a8cdf01be38e..12c1a6884f94 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.42.3";
+  version = "2.42.5";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-xiWmZ3iCmMUqY7v6Vbs6ksKTZVpKNkWK7Z5o6nTrfsE=";
+    hash = "sha256-JP5cwINQfdXK4JySCSJEDyG6dHlyXI4Nx3BWQ5Rj2ko=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: 0.61.0 -> 0.62.0
Date: Sat, 05 Dec 2026 14:57:11 +0000
Message-ID: <597960.patch.ad5f7e01ebdd@nixpkgs.nixlore.dev>
In-Reply-To: <597960@nixpkgs.nixlore.dev>
References: <597960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597960/commits/ad5f7e01ebdd0a5268d509dbac1731cd571109dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91d2155c8b1b7acf53e2d4568dd32edcf0738869)
---
 pkgs/by-name/gi/gitoxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 626037c17af8..102afce23e74 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitoxide";
-  version = "0.61.0";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "GitoxideLabs";
     repo = "gitoxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U7UW1CLwOiuru50bdoL+ka4W0FvC06w0lTNjPryQdwQ=";
+    hash = "sha256-5r3hDf/MEN3DCmIRpudi7N6SluJ7CRZhuT9luqeMnQI=";
   };
 
-  cargoHash = "sha256-yEzfxoUAOWj7zMfMKJEA9U/6VuPStMvmUU529/zGae4=";
+  cargoHash = "sha256-RGpIsz7/1/VQ6Octf09pvEmryVRu8VMDsKAcaNiWebI=";
 
   nativeBuildInputs = [
     cmake

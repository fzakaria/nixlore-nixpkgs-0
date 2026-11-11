From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whistle: 2.10.13 -> 2.10.14
Date: Wed, 11 Nov 2026 11:59:05 +0000
Message-ID: <586687.patch.d069171ec520@nixpkgs.nixlore.dev>
In-Reply-To: <586687@nixpkgs.nixlore.dev>
References: <586687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586687/commits/d069171ec5209a09a61a75b61c22b08cc4f1e017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whistle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
index 3bd15aa851c8..a7a03a06fa46 100644
--- a/pkgs/by-name/wh/whistle/package.nix
+++ b/pkgs/by-name/wh/whistle/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "whistle";
-  version = "2.10.13";
+  version = "2.10.14";
 
   src = fetchFromGitHub {
     owner = "avwo";
     repo = "whistle";
     rev = "v${version}";
-    hash = "sha256-k7GgOy/shHa/iyUn0QsyODuULdNAkFoCtAyO4HuSIrU=";
+    hash = "sha256-B45QijfX9LWsaX7OlhumyHj/QBNpers/KQEYvR4SjZQ=";
   };
 
-  npmDepsHash = "sha256-wV4iOe9nXrJx+1tYF0zYF+VsnHdq0ZHiSsC6D9zhvvY=";
+  npmDepsHash = "sha256-rNY3dyjcOTrHHAylHZDOnZCUbDSOsfM8uGV+jx5NEl4=";
 
   dontNpmBuild = true;
 

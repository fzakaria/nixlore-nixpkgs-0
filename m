From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcemapper: 0-unstable-2024-03-22 -> 0-unstable-2026-07-24
Date: Fri, 28 Aug 2026 20:26:37 +0000
Message-ID: <557499.patch.5f33ff39bd60@nixpkgs.nixlore.dev>
In-Reply-To: <557499@nixpkgs.nixlore.dev>
References: <557499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557499/commits/5f33ff39bd600e1d9133a60507ffec23939b8a7f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcemapper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sourcemapper/package.nix b/pkgs/by-name/so/sourcemapper/package.nix
index 98d6ae4c13e7..98d731e0499d 100644
--- a/pkgs/by-name/so/sourcemapper/package.nix
+++ b/pkgs/by-name/so/sourcemapper/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule {
   pname = "sourcemapper";
-  version = "0-unstable-2024-03-22";
+  version = "0-unstable-2026-07-24";
 
   src = fetchFromGitHub {
     owner = "denandz";
     repo = "sourcemapper";
-    rev = "467916e59f9f28f2df3c2fb209db32dabd057c92";
-    hash = "sha256-JuP8ElLyG+FynH0YYZqpZejbAwcCq5d9lj5hJYGW7+g=";
+    rev = "f739bd5dd266b0d0e2cfa17c0a132f79bd9a5ba9";
+    hash = "sha256-nOhybCGjy5CNdKDbQPANaVfprZX51Q71bmfxvX38yrw=";
   };
 
   vendorHash = null;

From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] subxt: drop stale cmake dep
Date: Sat, 02 May 2026 23:39:08 +0000
Message-ID: <515998.patch.c0407c87aee1@nixpkgs.nixlore.dev>
In-Reply-To: <515998@nixpkgs.nixlore.dev>
References: <515998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515998/commits/c0407c87aee1dc35a665063c8facda54138dab3e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subxt/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/su/subxt/package.nix b/pkgs/by-name/su/subxt/package.nix
index 3116edd57d40..c0921b95f301 100644
--- a/pkgs/by-name/su/subxt/package.nix
+++ b/pkgs/by-name/su/subxt/package.nix
@@ -2,7 +2,6 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  cmake,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,9 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "subxt"
   ];
 
-  # Needed by wabt-sys
-  nativeBuildInputs = [ cmake ];
-
   # Requires a running substrate node
   doCheck = false;
 

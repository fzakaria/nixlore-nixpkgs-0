From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nezha-theme-user: 2.0.1 -> 2.2.1
Date: Wed, 17 Jun 2026 13:28:15 +0000
Message-ID: <532669.patch.d5e9f091b8e6@nixpkgs.nixlore.dev>
In-Reply-To: <532669@nixpkgs.nixlore.dev>
References: <532669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532669/commits/d5e9f091b8e67b00fdd40f91e8766f567836eecc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5112234384de7fd25bc4d252ba84703f63a760fb)
---
 pkgs/by-name/ne/nezha-theme-user/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
index 90665ff1c9d0..3e5113d36309 100644
--- a/pkgs/by-name/ne/nezha-theme-user/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-user/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-user";
-  version = "2.0.1";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "hamster1963";
     repo = "nezha-dash-v1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3zaA3T4zW18caOQe5DBF8Zsms3cjks3Ywyfkyk6N2N0=";
+    hash = "sha256-X7NRpDeZqLijgbUQOEdML00TPRM2D55zlJkzWB2TKfM=";
   };
 
   # TODO: Switch to the bun build function once available in nixpkgs

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nezha: 2.8.2 -> 2.8.4
Date: Sat, 05 Dec 2026 04:28:52 +0000
Message-ID: <597797.patch.099ad0f4b230@nixpkgs.nixlore.dev>
In-Reply-To: <597797@nixpkgs.nixlore.dev>
References: <597797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597797/commits/099ad0f4b230a3ce9e704d695bfd4fe7a4a5138d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae8b9de641608c030655bfa059cf709131f665f1)
---
 pkgs/by-name/ne/nezha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index 67e91c51fc0e..c323af319f02 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -49,13 +49,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nezha";
-  version = "2.8.2";
+  version = "2.8.4";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m8krCSFvsP24UXPvNvRpylbfogRr6Bc+4qmk32b5Tb0=";
+    hash = "sha256-DoUjJug+gNZpDSmectMVp0xwkLcs9UcdWqXpQgpcvFE=";
   };
 
   proxyVendor = true;

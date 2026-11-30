From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.13.6 -> 1.14.0
Date: Mon, 30 Nov 2026 19:29:26 +0000
Message-ID: <595748.patch.50e5a8572cf9@nixpkgs.nixlore.dev>
In-Reply-To: <595748@nixpkgs.nixlore.dev>
References: <595748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595748/commits/50e5a8572cf927f3bc8fcde500d0f05bdc5568d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a35c8cea4e4669b2d69e76207efe35831ccba14)
---
 pkgs/by-name/fr/frankenphp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index ba9c2e70bbbc..089470831c1d 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.13.6";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8V/yfi4z8rqe+8MARDLkwGVZ+mT6DcH2KaDRJeuWzpM=";
+    hash = "sha256-drHX7P3xmnYSVWf29oV5fm5iJwsvlSqrAh/Wth65mP4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";

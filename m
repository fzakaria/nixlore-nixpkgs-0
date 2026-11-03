From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: 1.556.0 -> 1.565.3
Date: Tue, 03 Nov 2026 08:55:11 +0000
Message-ID: <582592.patch.7b9caa83efdf@nixpkgs.nixlore.dev>
In-Reply-To: <582592@nixpkgs.nixlore.dev>
References: <582592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582592/commits/7b9caa83efdfb0b5aba2d999d94f2692e2949363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index d3139a0f6b4c..d5861bab95d9 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
-  version = "1.556.0";
+  version = "1.565.3";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-js-${finalAttrs.version}.zip";
-    hash = "sha256-wYcFzRXZvj2HZEPkhaQU0YY5Zg/P0WkPl4oeS8h/bxY=";
+    hash = "sha256-YYzUQWbO2PrX1JI4BZbIOP39dN6v/p4Z+MLuP6G2pQQ=";
     stripRoot = false;
   };
 

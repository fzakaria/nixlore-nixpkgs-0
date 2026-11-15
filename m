From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: 1.565.3 -> 1.570.0
Date: Sun, 15 Nov 2026 04:04:58 +0000
Message-ID: <588462.patch.31f5033c5c8b@nixpkgs.nixlore.dev>
In-Reply-To: <588462@nixpkgs.nixlore.dev>
References: <588462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588462/commits/31f5033c5c8b95e2ddd7668b4b5c7b7ff2bbb657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 94e1007b2785..899d8e5aef82 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
-  version = "1.565.3";
+  version = "1.570.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-js-${finalAttrs.version}.zip";
-    hash = "sha256-YYzUQWbO2PrX1JI4BZbIOP39dN6v/p4Z+MLuP6G2pQQ=";
+    hash = "sha256-78wfV4pmaX8VBwWPX1RYI+ytZqPS/vIYTXffTBix91w=";
     stripRoot = false;
   };
 

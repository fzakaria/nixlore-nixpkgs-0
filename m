From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: 1.552.0 -> 1.556.0
Date: Wed, 21 Oct 2026 22:58:36 +0000
Message-ID: <577092.patch.8897e5dd3561@nixpkgs.nixlore.dev>
In-Reply-To: <577092@nixpkgs.nixlore.dev>
References: <577092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577092/commits/8897e5dd3561ef64c98815f9211f9e3faa5bfd0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 71f2eeeffce2..d3139a0f6b4c 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
-  version = "1.552.0";
+  version = "1.556.0";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-js-${finalAttrs.version}.zip";
-    hash = "sha256-F0q8GmUeLGjOq1mKI3t3USoHQ1Ism5cKkGwQ4V0OlOI=";
+    hash = "sha256-wYcFzRXZvj2HZEPkhaQU0YY5Zg/P0WkPl4oeS8h/bxY=";
     stripRoot = false;
   };
 

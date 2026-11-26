From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copilot-language-server: 1.570.0 -> 1.574.3
Date: Thu, 26 Nov 2026 18:46:40 +0000
Message-ID: <593762.patch.21258aa62aac@nixpkgs.nixlore.dev>
In-Reply-To: <593762@nixpkgs.nixlore.dev>
References: <593762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593762/commits/21258aa62aacc74bc0858da1dfd679cf97e0c57f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 899d8e5aef82..a179a9661450 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -13,14 +13,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "copilot-language-server";
-  version = "1.570.0";
+  version = "1.574.3";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchzip {
     url = "https://github.com/github/copilot-language-server-release/releases/download/${finalAttrs.version}/copilot-language-server-js-${finalAttrs.version}.zip";
-    hash = "sha256-78wfV4pmaX8VBwWPX1RYI+ytZqPS/vIYTXffTBix91w=";
+    hash = "sha256-PXNOs1V9YXToWm7rz86PB/WSjsciuXayqZtPRjKoUzg=";
     stripRoot = false;
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlint-rule-preset-ai-words-ja: 1.2.1 -> 1.2.2
Date: Sat, 03 Oct 2026 13:54:24 +0000
Message-ID: <569823.patch.db8926c83868@nixpkgs.nixlore.dev>
In-Reply-To: <569823@nixpkgs.nixlore.dev>
References: <569823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569823/commits/db8926c83868bcb09984fb4f05bdb0e72e3b6daf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
index 2b35e5c439cb..93cafd2703c8 100644
--- a/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
+++ b/pkgs/by-name/te/textlint-rule-preset-ai-words-ja/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "textlint-rule-preset-ai-words-ja";
-  version = "1.2.1";
+  version = "1.2.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "p1ass";
     repo = "textlint-rule-preset-ai-words-ja";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0QgNPVyheFdPLCLq6JJy5AFIJ5txr1TOvzJ2VFC2C0I=";
+    hash = "sha256-uQmcThe2eSFi8iOstUaA58PX/rvcLKyGGLXHwI/9gfc=";
   };
 
   pnpmDeps = fetchPnpmDeps {

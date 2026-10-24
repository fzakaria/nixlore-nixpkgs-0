From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.2.1-alpha.3 -> 0.2.1-rc.3
Date: Sat, 24 Oct 2026 18:35:42 +0000
Message-ID: <578424.patch.196d30985269@nixpkgs.nixlore.dev>
In-Reply-To: <578424@nixpkgs.nixlore.dev>
References: <578424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578424/commits/196d30985269bdc0013ea6aab970abd9941389ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 60319107d557..3c114fbc0b3d 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.2.1-alpha.3";
+  version = "0.2.1-rc.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-W8iZIFJ7+RlB1O88D0g7fmAgPIFhVu2xnjtkVl90fMg=";
+    hash = "sha256-jz2egrPfUQMdoZx8hzDx9ssN1Z5TXClP9CqtP3tGlJk=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-gfDO4Z6Uks1dFLs7A+96tqTKEF1zEbZjVsQZzSQPFYA=";
+    hash = "sha256-C9Aw9AS4r7zubaEuT6mLXQ+AhhMVlTxPZRKTpzRUkcU=";
   };
 
   nativeBuildInputs = [

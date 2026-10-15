From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.2.1-alpha.2 -> 0.2.1-alpha.3
Date: Thu, 15 Oct 2026 07:46:30 +0000
Message-ID: <574331.patch.60d916917b58@nixpkgs.nixlore.dev>
In-Reply-To: <574331@nixpkgs.nixlore.dev>
References: <574331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574331/commits/60d916917b58c6996291d04f9a645c34a07f30be
X-GitHub-Login: heliosran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 17e05e985aed..60319107d557 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.2.1-alpha.2";
+  version = "0.2.1-alpha.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-jTbJYG/X2yl5Gc7UxWHX8jel0tPQF1EC01QPdWRXvOU=";
+    hash = "sha256-W8iZIFJ7+RlB1O88D0g7fmAgPIFhVu2xnjtkVl90fMg=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-xj6Pw00JIpLHjRS7NROKTNY+GdExEKvHRyjJOwmyNXU=";
+    hash = "sha256-gfDO4Z6Uks1dFLs7A+96tqTKEF1zEbZjVsQZzSQPFYA=";
   };
 
   nativeBuildInputs = [

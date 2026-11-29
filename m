From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: 0.2.2-rc.3 -> 0.2.3-alpha.4
Date: Sun, 29 Nov 2026 03:55:52 +0000
Message-ID: <594873.patch.218b8241627e@nixpkgs.nixlore.dev>
In-Reply-To: <594873@nixpkgs.nixlore.dev>
References: <594873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594873/commits/218b8241627ed7fd4731009d5bb6a03ca1cc2f81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deepseek-harness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index cedce8e48151..37cc7c3818cc 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
-  version = "0.2.2-rc.3";
+  version = "0.2.3-alpha.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "deepseek-ai";
     repo = "deepseek-harness";
     tag = "dsh-v${finalAttrs.version}";
-    hash = "sha256-TG+bRRaRCv21XJ9DWcMQFbhRVFPj4ELOAttNHaEnM0U=";
+    hash = "sha256-9Hn6XpHrMqI7WFmaluhd8YC8tnnSPpBjsOsbdh7zJjs=";
 
     # Capture the commit hash at fetch time to avoid git build dependency
     leaveDotGit = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-md84fDBaEnqdQxlsTpaGTkGWWH1dLUGwlSp0EJ+aOA4=";
+    hash = "sha256-jjLnXfSNWVmZRPiDV0/vyzFk+yDMg6XBz7G64ERY/uE=";
   };
 
   nativeBuildInputs = [

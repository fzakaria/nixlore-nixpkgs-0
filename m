From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codexbar: 0.76.0 -> 0.85.0
Date: Thu, 03 Dec 2026 10:52:10 +0000
Message-ID: <597026.patch.9d901f992035@nixpkgs.nixlore.dev>
In-Reply-To: <597026@nixpkgs.nixlore.dev>
References: <597026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597026/commits/9d901f992035af8af6db6f1b5c90edf3aa84ab4a
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/steipete/CodexBar/releases/tag/v0.85.0
Diff: https://github.com/steipete/CodexBar/compare/v0.76.0...v0.85.0
---
 pkgs/by-name/co/codexbar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index 8a152e518ea1..cf9bfc2134af 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "codexbar";
-  version = "0.76.0";
+  version = "0.85.0";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
-    hash = "sha256-abKC78odg8FNhK1nzsW55PmM/qHORuAO+QJ5LsWCp6Q=";
+    hash = "sha256-haVVuXsdmN1Dr0rhtTy0DkCq7xF4J6S+5V56FQVniug=";
   };
 
   sourceRoot = ".";

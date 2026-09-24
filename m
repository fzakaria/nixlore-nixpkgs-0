From: "replicapra" <154707993+replicapra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-enhance: 0.7.0 -> 0.7.2
Date: Thu, 24 Sep 2026 09:03:47 +0000
Message-ID: <566447.patch.5b130577c813@nixpkgs.nixlore.dev>
In-Reply-To: <566447@nixpkgs.nixlore.dev>
References: <566447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566447/commits/5b130577c813f3f79f472109b656c0529ba62850
X-GitHub-Login: replicapra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dlvhdr/gh-enhance/releases/tag/v0.7.2
---
 pkgs/by-name/gh/gh-enhance/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
index 2650cbc8dc2b..968c628e75cb 100644
--- a/pkgs/by-name/gh/gh-enhance/package.nix
+++ b/pkgs/by-name/gh/gh-enhance/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo127Module,
   installShellFiles,
   stdenv,
   writableTmpDirAsHomeHook,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gh-enhance";
-  version = "0.7.0";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-enhance";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jNOrBmB7hf/Poa8PqlU48DFk2FOzRJseLllmrflQR2M=";
+    hash = "sha256-n75RASNnuGNSwzCZlag4qHFnNswTVbjRmbM3yrB6GVg=";
   };
 
-  vendorHash = "sha256-us25CXQC3cd3BTa+wOYArbBiMtwkgpfeCQoD3S7+3rU=";
+  vendorHash = "sha256-ZMocJFBRMB7gddQaSeR/Sa1A0OL5WDsxmOl8w5yUZh0=";
 
   ldflags = [
     "-s"

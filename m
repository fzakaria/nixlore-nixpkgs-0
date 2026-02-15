From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrepl: 0.6.1 -> 0.7.0
Date: Sun, 15 Feb 2026 23:50:39 +0000
Message-ID: <490865.patch.1a61474d3b40@nixpkgs.nixlore.dev>
In-Reply-To: <490865@nixpkgs.nixlore.dev>
References: <490865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490865/commits/1a61474d3b40f34e58a0a44704ee3e91d57e83c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zrepl/zrepl/compare/v0.6.1...v0.7.0

Changelog: https://github.com/zrepl/zrepl/releases/tag/v0.7.0
---
 pkgs/by-name/zr/zrepl/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zr/zrepl/package.nix b/pkgs/by-name/zr/zrepl/package.nix
index 1f1a8c7999b4..319af942b54e 100644
--- a/pkgs/by-name/zr/zrepl/package.nix
+++ b/pkgs/by-name/zr/zrepl/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "zrepl";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "zrepl";
     repo = "zrepl";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sFSWcJ0aBMay+ngUqnr0PKBMOfCcKHgBjff6KRpPZrg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D2ADK1mX6Aq0I2fBeNLZeJ0GdxWxi2ApiZqT4b72yf4=";
   };
 
-  vendorHash = "sha256-75fGejR7eiECsm1j3yIU1lAWaW9GrorrVnv8JEzkAtU=";
+  vendorHash = "sha256-yu/bKkcWhHJSQPU2F4C58RC7geVTVEcXHlV0DRn/sUs=";
 
   subPackages = [ "." ];
 
@@ -46,6 +46,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://zrepl.github.io/";
+    changelog = "https://github.com/zrepl/zrepl/releases/tag/${finalAttrs.src.tag}";
     description = "One-stop, integrated solution for ZFS replication";
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;

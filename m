From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jjui: 0.10.13 -> 0.10.14
Date: Thu, 26 Nov 2026 21:43:09 +0000
Message-ID: <593864.patch.2aa29e68c74b@nixpkgs.nixlore.dev>
In-Reply-To: <593864@nixpkgs.nixlore.dev>
References: <593864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593864/commits/2aa29e68c74bba5d0972d72b10187c9db7cc9db9
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/idursun/jjui/releases/tag/v0.10.14
Diff: https://github.com/idursun/jjui/compare/v0.10.13...v0.10.14
---
 pkgs/by-name/jj/jjui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index 668a7b964ebe..896c5f721f21 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "jjui";
-  version = "0.10.13";
+  version = "0.10.14";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "idursun";
     repo = "jjui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PWVdG6pWe01yqIS+jQXGhdt5IVbp2QwTJ1Xx29M2s8E=";
+    hash = "sha256-/uj5cySCLq1Est2syr55zvYXiTSl52NNYykIqlMtxv8=";
   };
 
   vendorHash = "sha256-HsS83QvwtKzQigmw3o04fYczvQdLSHXZ2TWsKYTsAoc=";

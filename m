From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jjui: 0.10.12 -> 0.10.13
Date: Fri, 13 Nov 2026 07:29:14 +0000
Message-ID: <587546.patch.19804be285d9@nixpkgs.nixlore.dev>
In-Reply-To: <587546@nixpkgs.nixlore.dev>
References: <587546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587546/commits/19804be285d96156f1fd45cefe798dbafba2222c
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/idursun/jjui/releases/tag/v0.10.13
Diff: https://github.com/idursun/jjui/compare/v0.10.12...v0.10.13
---
 pkgs/by-name/jj/jjui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index b587a9c2a458..668a7b964ebe 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -8,7 +8,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "jjui";
-  version = "0.10.12";
+  version = "0.10.13";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,10 +16,10 @@ buildGo127Module (finalAttrs: {
     owner = "idursun";
     repo = "jjui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tPPvsuMeMIrlSZLkTVXLNrlF6BerNsNjc0vfYO31F18=";
+    hash = "sha256-PWVdG6pWe01yqIS+jQXGhdt5IVbp2QwTJ1Xx29M2s8E=";
   };
 
-  vendorHash = "sha256-gHfE924uFXtSyRbt2uxK+1/lU04aC1wCgoHWJ3gE7xo=";
+  vendorHash = "sha256-HsS83QvwtKzQigmw3o04fYczvQdLSHXZ2TWsKYTsAoc=";
 
   excludedPackages = [
     # docker-based pty tests

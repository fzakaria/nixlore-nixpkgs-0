From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazysql: 0.5.9 -> 0.7.0
Date: Sat, 31 Oct 2026 20:35:41 +0000
Message-ID: <581525.patch.fbb9fc6e2680@nixpkgs.nixlore.dev>
In-Reply-To: <581525@nixpkgs.nixlore.dev>
References: <581525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581525/commits/fbb9fc6e2680fe47c4b6e216f285b333171c028b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jorgerojas26/lazysql/releases/tag/v0.7.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/la/lazysql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
index c9fe82c40c8a..a8b1e0aa501f 100644
--- a/pkgs/by-name/la/lazysql/package.nix
+++ b/pkgs/by-name/la/lazysql/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazysql";
-  version = "0.5.9";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "jorgerojas26";
     repo = "lazysql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A9arRNJXJGbb1xuSknTVhNNe+KGxFdtv4Qhpe9stRF8=";
+    hash = "sha256-s22JHYS8H1KQb54mExJlh1yrADcgLohf5/xeevnrxAo=";
   };
 
-  vendorHash = "sha256-g2gXH0PzleT77ycLosflk7gyHL59mFtDD/6ImWtGg7o=";
+  vendorHash = "sha256-dhQRURBA8WzA0uweIWcS/x9edClGatbMCcOn55xlF2w=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"

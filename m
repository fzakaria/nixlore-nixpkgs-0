From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wox: 2.2.0 -> 2.3.0
Date: Mon, 13 Jul 2026 16:20:08 +0000
Message-ID: <541522.patch.4e046963da26@nixpkgs.nixlore.dev>
In-Reply-To: <541522@nixpkgs.nixlore.dev>
References: <541522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541522/commits/4e046963da267269fa1fe18fd322dc39b14ec0b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index a35c3c2e31be..173847c7fdcc 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -23,16 +23,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "wox";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FbOnENSko/BYtTI7z2Ep+IIYufgZpNWcz6d0mqhTL5g=";
+    hash = "sha256-XYPGCHsO5qi5pSTd2M54aAkdMGU0uHaIpZry5+7nuvE=";
   };
 
-  vendorHash = "sha256-IDcIEZVCJp1ls5c2fblgX+I+MhfRDXqFbf0GhgcFiTo=";
+  vendorHash = "sha256-gVDOCMBNKY7mJkjUOeO3Y78o/57iftmC4q6tE7Hgcto=";
 
   sourceRoot = "${finalAttrs.src.name}/wox.core";
 

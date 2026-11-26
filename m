From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/93] vcluster: 0.35.1 -> 0.38.0
Date: Thu, 26 Nov 2026 10:36:58 +0000
Message-ID: <593545.patch.05739d822eb5@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/05739d822eb52b9ede8bf79bf4393f45659621d5
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcluster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
index d6bc77105e74..3651678f3ba8 100644
--- a/pkgs/by-name/vc/vcluster/package.nix
+++ b/pkgs/by-name/vc/vcluster/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "vcluster";
-  version = "0.35.1";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "loft-sh";
     repo = "vcluster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-31PGY6x+D0QJCS8VyTPS2AVEB/aw1hV/miijsqwpALI=";
+    hash = "sha256-EyYPItwqY+91k8vFD6FO7WC7gU6NHC7VvkoIWOJDLA8=";
   };
 
   vendorHash = null;

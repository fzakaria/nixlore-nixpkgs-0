From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.11.0 -> 1.13.0
Date: Fri, 27 Nov 2026 00:13:55 +0000
Message-ID: <593916.patch.9e44b02c3be7@nixpkgs.nixlore.dev>
In-Reply-To: <593916@nixpkgs.nixlore.dev>
References: <593916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593916/commits/9e44b02c3be7f58549f70c79a77840c2887049a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index fddaf0c7ca95..0a8143bff2fb 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapAppImage (finalAttrs: {
   pname = "bazecor";
-  version = "1.11.0";
+  version = "1.13.0";
 
   src = fetchurl {
     url = "https://github.com/Dygmalab/Bazecor/releases/download/v${finalAttrs.version}/Bazecor-${finalAttrs.version}-x64.AppImage";
-    hash = "sha256-8mTTEiKhBdqyDMKJn25XM6Q0ITEa6/P2fmFvl2L2scM=";
+    hash = "sha256-Iuar6Uv6gfQh4m/wtYJszP7lmP3ZJXLm+LgCJJjs5i8=";
   };
 
   contents = appimageTools.extract {

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whale: 0.1.62 -> 0.1.63
Date: Sat, 01 Aug 2026 20:15:09 +0000
Message-ID: <548192.patch.2c9492676def@nixpkgs.nixlore.dev>
In-Reply-To: <548192@nixpkgs.nixlore.dev>
References: <548192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548192/commits/2c9492676def2b08db50b1c794fa1c6745586284
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usewhale/Whale/compare/v0.1.62...v0.1.63

Changelog: https://github.com/usewhale/Whale/releases/tag/v0.1.63
---
 pkgs/by-name/wh/whale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whale/package.nix b/pkgs/by-name/wh/whale/package.nix
index 71090fabc427..0f27c8a51bc7 100644
--- a/pkgs/by-name/wh/whale/package.nix
+++ b/pkgs/by-name/wh/whale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "whale";
-  version = "0.1.62";
+  version = "0.1.63";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "usewhale";
     repo = "Whale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EvuNdgpW5M+i33tGLurQDq0z+Ht/z5agIsaWWapXqpY=";
+    hash = "sha256-hrPMYaXMLM1+nrv80b3/Ue1JkJ56QvdndhSAsXt5fi8=";
   };
 
   vendorHash = "sha256-YBY5b2SLcWeiCQDZELJdsi+mJ+YEuo+yTbotUlLgqEA=";

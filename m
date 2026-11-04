From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xepub: 1.0.2 -> 1.0.3
Date: Wed, 04 Nov 2026 00:29:34 +0000
Message-ID: <582927.patch.3425cc13e657@nixpkgs.nixlore.dev>
In-Reply-To: <582927@nixpkgs.nixlore.dev>
References: <582927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582927/commits/3425cc13e65792dab05110a39d36c20ba08433fa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/xepub/compare/1.0.2...1.0.3
---
 pkgs/by-name/xe/xepub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepub/package.nix b/pkgs/by-name/xe/xepub/package.nix
index 4b80e98b6bf7..099fd518e9c3 100644
--- a/pkgs/by-name/xe/xepub/package.nix
+++ b/pkgs/by-name/xe/xepub/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xepub";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xepub";
     tag = finalAttrs.version;
-    hash = "sha256-OPCX5989u+CuDJjPOPgkhrmU8k4/HQV8Ge01q+go2Qk=";
+    hash = "sha256-4/xsEuXWbMdHN9aeMoF2xkSL+7h6Sv+6odENuD0oIHk=";
   };
 
   strictDeps = true;

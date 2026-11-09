From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_yaziPlugins.yatline:_0.5.0_=E2=86=92_0.5.1?=
Date: Mon, 09 Nov 2026 16:19:08 +0000
Message-ID: <585556.patch.1cb617627adf@nixpkgs.nixlore.dev>
In-Reply-To: <585556@nixpkgs.nixlore.dev>
References: <585556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585556/commits/1cb617627adf24c78ade3dd1e531e0b83ca1e8d0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/imsi32/yatline.yazi/compare/c5d4b487d6277dd68ea9d3c6537641bf4ae9cf8e...dc44b737791c07a8e2de54d8838cfe304853d780
---
 pkgs/by-name/ya/yazi/plugins/yatline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
index 6ef66039aee1..49994cc88816 100644
--- a/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin (finalAttrs: {
   pname = "yatline.yazi";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "imsi32";
     repo = "yatline.yazi";
-    tag = "v0.5.0";
-    hash = "sha256-HjTRAfUHs6vlEWKruQWeA2wT/Mcd+WEHM90egFTYcWQ=";
+    tag = "v0.5.1";
+    hash = "sha256-U7MAZSc0iPiRvLZM8tKbNd749pblarB1Y48lH13uLuU=";
   };
 
   meta = {

From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stalwart_0_16.webui: 1.0.4 -> 1.0.6
Date: Tue, 28 Jul 2026 10:43:54 +0000
Message-ID: <546624.patch.84687b1db3e8@nixpkgs.nixlore.dev>
In-Reply-To: <546624@nixpkgs.nixlore.dev>
References: <546624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546624/commits/84687b1db3e82f11fe4ddbd469708fd091ec629f
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stalwart_0_16/webui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
index 5b0fc58e41a3..c73d1609ed25 100644
--- a/pkgs/by-name/st/stalwart_0_16/webui.nix
+++ b/pkgs/by-name/st/stalwart_0_16/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "1.0.4";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V1g5lzkmO2NadRETwmp7ijEuzG3n83uO+6O1wdlF8G8=";
+    hash = "sha256-OYfuoZLGbAgmCI7bQ63Xyz/55pFORMo21yDJwmnIQQE=";
   };
 
-  npmDepsHash = "sha256-XusIkv2lSwO/FXy+QsLAtcrSwN28SUa07/kj39Mr+u0=";
+  npmDepsHash = "sha256-MGiXcTtp9JEYiNxKg2xbhuhVzkIGQoqcobrTJ8pFLEg=";
   __structuredAttrs = true;
 
   env = {

From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tempo:_3.0.3_=E2=86=92_3.1.0?=
Date: Wed, 07 Oct 2026 16:36:13 +0000
Message-ID: <571406.patch.0304a4fb9a00@nixpkgs.nixlore.dev>
In-Reply-To: <571406@nixpkgs.nixlore.dev>
References: <571406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571406/commits/0304a4fb9a00759a2d2914da68aceb4bfd59109b
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic updates seemed to be failing because it needed a new go,
so bump that.
---
 pkgs/by-name/te/tempo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index 56e14dd80939..0ff016d64ba6 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "tempo";
-  version = "3.0.3";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tempo";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-DZ/tUlZyNFNk66h38kuarU4o5P1tPuVVk5pYZ+4gRSo=";
+    hash = "sha256-xDFB8go1dVMDQBRpcD7CkNolLOjv8pyY1kyZZPIWJ9w=";
   };
 
   vendorHash = null;

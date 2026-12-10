From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: 1.1010 -> 1.1017
Date: Thu, 10 Dec 2026 15:29:50 +0000
Message-ID: <600378.patch.3c36231111ba@nixpkgs.nixlore.dev>
In-Reply-To: <600378@nixpkgs.nixlore.dev>
References: <600378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600378/commits/3c36231111bac27b52a6dc57c9cf53480b8288d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuna/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
index e4b10f0d7c44..f437501690e1 100644
--- a/pkgs/by-name/ku/kuna/package.nix
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kuna";
-  version = "1.1010";
+  version = "1.1017";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Noelo-Lab";
     repo = "kuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JFe4+5u/RDOiH+8UBXMVqUWMyXTP/TPpfGtpp6Bw9io=";
+    hash = "sha256-2+LSrL+lU8+mdqsGp0lW5h6bZq3fKiHILLdKjjqsgVY=";
   };
 
-  cargoHash = "sha256-z22PrtMo5z3uZAe3+Qc//mjxHEoOrfk1TpXZuARaYSg=";
+  cargoHash = "sha256-EgCUP8J3NopinFx2NzvtGbH1eJ0vbVYRQIs72s7MIko=";
   cargoRoot = "decompiler";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 

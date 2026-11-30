From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: 1.1000 -> 1.1010
Date: Mon, 30 Nov 2026 13:47:30 +0000
Message-ID: <595571.patch.1136b8efb1ab@nixpkgs.nixlore.dev>
In-Reply-To: <595571@nixpkgs.nixlore.dev>
References: <595571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595571/commits/1136b8efb1abf8e7ce5ccb780feb5bb3c470e871
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuna/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
index ee769c4e02dc..e4b10f0d7c44 100644
--- a/pkgs/by-name/ku/kuna/package.nix
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kuna";
-  version = "1.1000";
+  version = "1.1010";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Noelo-Lab";
     repo = "kuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AncN5mTFiT2P4xCHZRQS1oZfztkY+3inU7ytE66UFwI=";
+    hash = "sha256-JFe4+5u/RDOiH+8UBXMVqUWMyXTP/TPpfGtpp6Bw9io=";
   };
 
-  cargoHash = "sha256-k7QqfRPOeNYs3V5MwiCZJoXMfRuFiAA2EpsXdLPMcKo=";
+  cargoHash = "sha256-z22PrtMo5z3uZAe3+Qc//mjxHEoOrfk1TpXZuARaYSg=";
   cargoRoot = "decompiler";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 

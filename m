From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandhole: 0.10.4 -> 0.10.5
Date: Mon, 02 Nov 2026 22:55:39 +0000
Message-ID: <582445.patch.37285399d278@nixpkgs.nixlore.dev>
In-Reply-To: <582445@nixpkgs.nixlore.dev>
References: <582445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582445/commits/37285399d2780533e4d16a5f4bc7bc246c214fd6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandhole/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
index d34b83275f7f..e3aa5289c422 100644
--- a/pkgs/by-name/sa/sandhole/package.nix
+++ b/pkgs/by-name/sa/sandhole/package.nix
@@ -4,28 +4,26 @@
   installShellFiles,
   lib,
   lld,
-  perl,
   rustPlatform,
   stdenv,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sandhole";
-  version = "0.10.4";
+  version = "0.10.5";
 
   src = fetchFromCodeberg {
     owner = "sandhole";
     repo = "sandhole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B5Viu9xdUrwZKbV9lUO1gtj7jAMibIoPetCrQFlHqNg=";
+    hash = "sha256-jxjmtAPvXrNODaSh++Rr3GiSGfp3rGt8ThsxdLipx/E=";
   };
 
-  cargoHash = "sha256-z+KxjwggxbYUpvh6L2ZY/dAXL0jiSt8LAvUk7G5fXbM=";
+  cargoHash = "sha256-RIC4cGibK1mDRp9t4KnXC4ySGMkWdA/8c9mldkGnAT0=";
 
   nativeBuildInputs = [
     cmake
     installShellFiles
-    perl
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ lld ];
 

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rumdl: remove gitMinimal from nativeCheckInputs
Date: Wed, 11 Nov 2026 08:25:31 +0000
Message-ID: <586610.patch.ab8829a7449c@nixpkgs.nixlore.dev>
In-Reply-To: <586610@nixpkgs.nixlore.dev>
References: <586610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586610/commits/ab8829a7449cc4354092ff83ecff20d4fc27cc3d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 98c67760d7cd..9d0de7913886 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -4,7 +4,6 @@
   rustPlatform,
   installShellFiles,
   pkg-config,
-  gitMinimal,
   rust-jemalloc-sys,
   aws-lc,
   stdenv,
@@ -36,10 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  nativeCheckInputs = [
-    gitMinimal
-  ];
-
   buildInputs = [
     rust-jemalloc-sys
   ];

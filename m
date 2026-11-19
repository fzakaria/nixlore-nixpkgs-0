From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuna: 1.992 -> 1.1000
Date: Thu, 19 Nov 2026 07:49:10 +0000
Message-ID: <590267.patch.e6e1b8b5538a@nixpkgs.nixlore.dev>
In-Reply-To: <590267@nixpkgs.nixlore.dev>
References: <590267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590267/commits/e6e1b8b5538a0bda909618b546cd0de15e64e8ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuna/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuna/package.nix b/pkgs/by-name/ku/kuna/package.nix
index a74a5756bd21..ee769c4e02dc 100644
--- a/pkgs/by-name/ku/kuna/package.nix
+++ b/pkgs/by-name/ku/kuna/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kuna";
-  version = "1.992";
+  version = "1.1000";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Noelo-Lab";
     repo = "kuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hCtTtjuPVszRj5YePcCpBpWVbEPfuqI3sirIHW4IVBk=";
+    hash = "sha256-AncN5mTFiT2P4xCHZRQS1oZfztkY+3inU7ytE66UFwI=";
   };
 
-  cargoHash = "sha256-sEveoznKZqEOEw5TMBxvDxk0dAos5sqeQ93xKhjlRnw=";
+  cargoHash = "sha256-k7QqfRPOeNYs3V5MwiCZJoXMfRuFiAA2EpsXdLPMcKo=";
   cargoRoot = "decompiler";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 

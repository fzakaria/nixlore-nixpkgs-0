From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cachix: 1.11.1 -> 1.12.0
Date: Mon, 10 Aug 2026 17:51:08 +0000
Message-ID: <551216.patch.368fb95ad952@nixpkgs.nixlore.dev>
In-Reply-To: <551216@nixpkgs.nixlore.dev>
References: <551216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551216/commits/368fb95ad952c107228cae081e5e2379a565dbab
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/cachix/blob/v1.12.0/cachix/CHANGELOG.md

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b6a4f399ac37..6463b0480034 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3416,13 +3416,13 @@ with haskellLib;
 # Manually maintained
 // (
   let
-    version = "1.11.1";
+    version = "1.12.0";
 
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
-      tag = "v${version}";
-      hash = "sha256-TuvKVBX60mqyMT6OB5JqVEh1YIWtFMR/igLCaCdC9tw=";
+      rev = "e3609f93799354c50e4126d6423ede6dd317e2f2";
+      hash = "sha256-AOhHyBEk8LOiAU9tgmNJPJAKKUVDQFzTNSLe62FPxpY=";
     };
   in
   {
@@ -3441,6 +3441,7 @@ with haskellLib;
         drv.override {
           nix = self.hercules-ci-cnix-store.nixPackage;
           hnix-store-core = self.hnix-store-core_0_8_0_0;
+          hnix-store-nar = self.hnix-store-nar;
         }
       )
     ];

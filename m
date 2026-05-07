From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cachix: 1.11.0 -> 1.11.1
Date: Thu, 07 May 2026 17:01:23 +0000
Message-ID: <517758.patch.b5bfb946e442@nixpkgs.nixlore.dev>
In-Reply-To: <517758@nixpkgs.nixlore.dev>
References: <517758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517758/commits/b5bfb946e442c3ef5cf4d97706bc92219274e24d
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef0381a6c58b..f0d47a8d9b1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3751,13 +3751,13 @@ with haskellLib;
 # Manually maintained
 // (
   let
-    version = "1.11.0";
+    version = "1.11.1";
 
     src = pkgs.fetchFromGitHub {
       owner = "cachix";
       repo = "cachix";
       tag = "v${version}";
-      hash = "sha256-CWhnwL2M83/ItapPVeJqCevRoQttesYxJ1h0Mo6ZCXs=";
+      hash = "sha256-TuvKVBX60mqyMT6OB5JqVEh1YIWtFMR/igLCaCdC9tw=";
     };
   in
   {

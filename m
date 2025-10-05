From: "Alvaro Aleman" <alvaroaleman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] go_1_25: 1.25rc3 -> 1.25.0
Date: Sun, 05 Oct 2025 15:21:27 +0000
Message-ID: <448882.patch.8f0c29f21139@nixpkgs.nixlore.dev>
In-Reply-To: <448882@nixpkgs.nixlore.dev>
References: <448882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448882/commits/8f0c29f2113986e26303d8664f101a347ff07d94
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eae238e32a7f2e508367158697fc47e06885156c)
---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index 7baa68f40409..6519a922bc6c 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25rc3";
+  version = "1.25.0";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-Rw4LjnCmjyhV59AJ8TXsgLPRgIXSxOU323Xmrkliv3Q=";
+    hash = "sha256-S9AekSlyB7+kUOpA1NWpOxtTGl5DhHOyoG4Y4HciciU=";
   };
 
   strictDeps = true;

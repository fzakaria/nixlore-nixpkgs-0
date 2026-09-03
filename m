From: "Brad Fitzpatrick" <bradfitz@tailscale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_1_27: 1.27.0 -> 1.27.1
Date: Thu, 03 Sep 2026 22:38:11 +0000
Message-ID: <559681.patch.1d64571ef848@nixpkgs.nixlore.dev>
In-Reply-To: <559681@nixpkgs.nixlore.dev>
References: <559681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559681/commits/1d64571ef848ee3cf8b4fbb85a203b1695dca887
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://go.dev/doc/devel/release#go1.27.minor
(cherry picked from commit 03335609f036c76f18df379369f92b57973fea73)
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index afa36cce9880..5699d79277c8 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27.0";
+  version = "1.27.1";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-cAJAPXzERSnvbSb2mkSBgmM5Xq18FsBaWAiuBH6+sOU=";
+    hash = "sha256-TkCKuuEm2Ra2FkYnGT8sVPDjyhMS1pO4bbRfhiqyOLE=";
   };
 
   strictDeps = true;

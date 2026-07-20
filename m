From: "Eric Rauer" <eric@rauer.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.26.4 -> 1.26.5
Date: Mon, 20 Jul 2026 00:11:40 +0000
Message-ID: <543658.patch.3e766d1dba76@nixpkgs.nixlore.dev>
In-Reply-To: <543658@nixpkgs.nixlore.dev>
References: <543658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543658/commits/3e766d1dba76d3982c4a359f631040453bec48c5
X-GitHub-Login: ericr3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 242fa4c91de8..b9c04a91729c 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.4";
+  version = "1.26.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-T2aKMvv8ETLmqIH7lowvHa2mMUkqM5IRc1+7JVpCYC0=";
+    hash = "sha256-SVvkvIcXasVnOS5bQRar2YRm0z17SdQedkzMaXay3EI=";
   };
 
   strictDeps = true;

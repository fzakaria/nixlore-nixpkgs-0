From: "Leon Klingele" <git@leonklingele.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/86] go_1_26: 1.26.3 -> 1.26.4
Date: Mon, 22 Jun 2026 12:59:30 +0000
Message-ID: <534248.patch.9b9b7a4d93c6@nixpkgs.nixlore.dev>
In-Reply-To: <534248@nixpkgs.nixlore.dev>
References: <534248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534248/commits/9b9b7a4d93c6a21aaa03d11cef8024c222cb991c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b359a44a033e0c805540f60c26d9834357ba341c)
(cherry picked from commit f16209a21ec4da1743f1137e02a62b93c4fe10cd)
---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 01704593ad77..242fa4c91de8 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.3";
+  version = "1.26.4";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-HGRoddCqh5kTMYTtV895/yS97+jIggRwYCqdPW2Rkrg=";
+    hash = "sha256-T2aKMvv8ETLmqIH7lowvHa2mMUkqM5IRc1+7JVpCYC0=";
   };
 
   strictDeps = true;

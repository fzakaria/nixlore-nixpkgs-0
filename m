From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] terraform: switch back to buildGoModule
Date: Mon, 02 Nov 2026 06:01:29 +0000
Message-ID: <582099.patch.00e76ce75ed1@nixpkgs.nixlore.dev>
In-Reply-To: <582099@nixpkgs.nixlore.dev>
References: <582099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582099/commits/00e76ce75ed12da224f5266fbb0bbfa87e4f98cc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.27 is now the default
---
 pkgs/by-name/te/terraform/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 37ff0c49288f..aaff6600d7d6 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   makeWrapper,
   runCommand,
@@ -14,7 +14,7 @@
 }:
 
 let
-  package = buildGo127Module rec {
+  package = buildGoModule rec {
     pname = "terraform";
     version = "1.17.1";
 

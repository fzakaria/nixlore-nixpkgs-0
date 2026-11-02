From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] opentofu: switch back to buildGoModule
Date: Mon, 02 Nov 2026 06:01:27 +0000
Message-ID: <582099.patch.c77d5f7e87e0@nixpkgs.nixlore.dev>
In-Reply-To: <582099@nixpkgs.nixlore.dev>
References: <582099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582099/commits/c77d5f7e87e00c5f8054105dbda46a295c9bda22
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.27 is now the default
---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 651ed1ccdd81..8547b933ecaf 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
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
     pname = "opentofu";
     version = "1.13.5";
 

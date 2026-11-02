From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gh: switch back to buildGoModule
Date: Mon, 02 Nov 2026 06:01:26 +0000
Message-ID: <582099.patch.7736c33b5b40@nixpkgs.nixlore.dev>
In-Reply-To: <582099@nixpkgs.nixlore.dev>
References: <582099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582099/commits/7736c33b5b4018f1c493f433cf9e4c0df67053c6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.27 is now the default
---
 pkgs/by-name/gh/gh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 291ac3c6931d..d220ea0905d2 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo127Module,
+  buildGoModule,
   installShellFiles,
   stdenv,
   versionCheckHook,
@@ -12,7 +12,7 @@
   openssh,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "gh";
   version = "2.103.3";
 

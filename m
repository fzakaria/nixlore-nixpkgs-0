From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailscale: 1.90.2 -> 1.90.3
Date: Mon, 27 Oct 2025 21:58:56 +0000
Message-ID: <456304.patch.5ce81b1a4ac7@nixpkgs.nixlore.dev>
In-Reply-To: <456304@nixpkgs.nixlore.dev>
References: <456304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456304/commits/5ce81b1a4ac7a9c1b77c18adbd39f48aebbb11cf
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://tailscale.com/changelog#2025-10-27

Most important change:

1. tailscaled starts up as expected in a no router configuration environment.
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index ec9b9f06f8fc..bc3a35eb7e6b 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale";
-  version = "1.90.2";
+  version = "1.90.3";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GToL03vH0/H6p3IN/UgFijlbonZ+48asr/XqzGQ0px4=";
+    hash = "sha256-vEsglSB+qCZ/JyPUOUBtA1mth/Ytg6giFbkYqwBZVmQ=";
   };
 
   vendorHash = "sha256-rV3C2Vi48FCifGt58OdEO4+Av0HRIs8sUJVvp/gEBLw=";

From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.17.1 -> 2.19.0
Date: Wed, 04 Nov 2026 01:10:48 +0000
Message-ID: <582942.patch.4004ab39718b@nixpkgs.nixlore.dev>
In-Reply-To: <582942@nixpkgs.nixlore.dev>
References: <582942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582942/commits/4004ab39718b0421087b71d332c38774741282a2
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/goreleaser/goreleaser/releases/tag/v2.19.0
---
 pkgs/by-name/go/goreleaser/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 72907ef718bf..be759b9593b9 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -1,16 +1,16 @@
 {
   stdenv,
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   buildPackages,
   testers,
   goreleaser,
 }:
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.17.1";
+  version = "2.19.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo126Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cySoo8JwvO92+78LXquQ+yJYkTwfEAVdA0fOj2xuWas=";
+    hash = "sha256-J0KEUPPWIcV6SVo5qU/Dr+46vK6gNRoK61xRDbGUeX4=";
   };
 
-  vendorHash = "sha256-gWpBkATeT3qqLozSpVySm/BUlCkPLeltBDC/JvTUetg=";
+  vendorHash = "sha256-rl11GsE/lH0IWUhMDoIJKPzmlZOp4PVVVXivtbmc/Fw=";
 
   ldflags = [
     "-s"

From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] grit: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:42 +0000
Message-ID: <581957.patch.77817ffddc11@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/77817ffddc110dc3e5ff3c0f8378c07aaf2236e9
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grit/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gr/grit/package.nix b/pkgs/by-name/gr/grit/package.nix
index a671087df4da..f5552adf4d64 100644
--- a/pkgs/by-name/gr/grit/package.nix
+++ b/pkgs/by-name/gr/grit/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   buildGoModule,
   fetchFromGitHub,
@@ -19,7 +18,6 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-iMMkjJ5dnlr0oSCifBQPWkInQBCp1bh23s+BcKzDNCg=";
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Multitree-based personal task manager";
     homepage = "https://github.com/climech/grit";
     license = lib.licenses.mit;

From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbootimage: drop unused pcre dependency
Date: Tue, 02 Jun 2026 03:46:25 +0000
Message-ID: <526964.patch.78aa5748afaa@nixpkgs.nixlore.dev>
In-Reply-To: <526964@nixpkgs.nixlore.dev>
References: <526964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526964/commits/78aa5748afaa038cb64629180647fca95b79e14b
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbootimage/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkbootimage/package.nix b/pkgs/by-name/mk/mkbootimage/package.nix
index 477497d147ff..d4adce391965 100644
--- a/pkgs/by-name/mk/mkbootimage/package.nix
+++ b/pkgs/by-name/mk/mkbootimage/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   elfutils,
-  pcre,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
   # See https://github.com/NixOS/nixpkgs/pull/271568
   buildInputs = [
     elfutils
-    pcre
   ];
 
   postPatch = ''

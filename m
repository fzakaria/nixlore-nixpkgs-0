From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] git-instafix: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:40 +0000
Message-ID: <581957.patch.692133b9f11f@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/692133b9f11f172053ba397d51d78c92c18f930e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-instafix/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
index 410e349fa4fa..cdb1c4d1f70e 100644
--- a/pkgs/by-name/gi/git-instafix/package.nix
+++ b/pkgs/by-name/gi/git-instafix/package.nix
@@ -5,7 +5,6 @@
   oniguruma,
   pkg-config,
   rustPlatform,
-  stdenv,
   fetchFromGitHub,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,6 +44,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mightyiam
       quodlibetor
     ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

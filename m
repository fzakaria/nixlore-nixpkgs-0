From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/42] git-instafix: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:15 +0000
Message-ID: <581583.patch.54de72af1cc7@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/54de72af1cc791ee30191c778d88fe0d90b5b3b2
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

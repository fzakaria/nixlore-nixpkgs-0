From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] flitter: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:38 +0000
Message-ID: <581957.patch.03e7139ea723@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/03e7139ea723b758f0a01a340432f7ccdaa28b5e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flitter/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flitter/package.nix b/pkgs/by-name/fl/flitter/package.nix
index 1ca7ab4d0bf0..3f05c9197c6b 100644
--- a/pkgs/by-name/fl/flitter/package.nix
+++ b/pkgs/by-name/fl/flitter/package.nix
@@ -35,6 +35,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/alexozer/flitter";
     platforms = lib.platforms.unix;
     mainProgram = "flitter";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

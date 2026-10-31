From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/42] flitter: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:12 +0000
Message-ID: <581583.patch.79d982d34945@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/79d982d3494539b1bf441d1fdc0b08a18f495cfc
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

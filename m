From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fjo: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:33 +0000
Message-ID: <581956.patch.9b188e7afe38@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956/commits/9b188e7afe38c3931f40d57d3db18c40f5c28974
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fj/fjo/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
index f06c505c5ae1..7ed8f7e0b817 100644
--- a/pkgs/by-name/fj/fjo/package.nix
+++ b/pkgs/by-name/fj/fjo/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromCodeberg,
   rustPlatform,
   openssl,
@@ -28,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://codeberg.org/VoiDD/fjo";
     license = lib.licenses.agpl3Only;
     mainProgram = "berg";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] fjo: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:02 +0000
Message-ID: <581583.patch.c18dec84cb52@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/c18dec84cb52a20a71bc9f6f64cb0f2fb671bba8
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

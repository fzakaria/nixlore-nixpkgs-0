From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] coan: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:30 +0000
Message-ID: <581955.patch.a7cb92494b3e@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955/commits/a7cb92494b3e21abb8eaa55d0bc43d7556a644c6
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coan/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/coan/package.nix b/pkgs/by-name/co/coan/package.nix
index 4d8f8720c94e..6743ce525299 100644
--- a/pkgs/by-name/co/coan/package.nix
+++ b/pkgs/by-name/co/coan/package.nix
@@ -48,7 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://coan2.sourceforge.net/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

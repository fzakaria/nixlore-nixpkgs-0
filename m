From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] coan: unbreak on darwin
Date: Sat, 31 Oct 2026 23:28:56 +0000
Message-ID: <581583.patch.6771eae3f9df@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/6771eae3f9dfaf0616f8e46981c70f456666228a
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

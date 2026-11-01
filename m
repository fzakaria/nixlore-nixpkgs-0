From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] enigma: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:36 +0000
Message-ID: <581957.patch.15829222b6ad@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/15829222b6ada1ab7a271effeac4e82cdcbeab44
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enigma/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/enigma/package.nix b/pkgs/by-name/en/enigma/package.nix
index 6020e4f75a6c..77f2f45c9b5c 100644
--- a/pkgs/by-name/en/enigma/package.nix
+++ b/pkgs/by-name/en/enigma/package.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
       free
     ]; # source + bundles libs + art
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ iblech ];
     homepage = "https://www.nongnu.org/enigma/";
   };

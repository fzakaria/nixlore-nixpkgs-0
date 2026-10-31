From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] enigma: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:09 +0000
Message-ID: <581583.patch.d21ff6150496@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/d21ff61504967ee06d12d99aa48b833b869eb15e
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

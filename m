From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lc0: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:43 +0000
Message-ID: <581958.patch.de443d0db5b0@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958/commits/de443d0db5b0810923ea62094fb8c35621177663
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lc0/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lc/lc0/package.nix b/pkgs/by-name/lc/lc0/package.nix
index cc79a4b3665a..49871b183ca0 100644
--- a/pkgs/by-name/lc/lc0/package.nix
+++ b/pkgs/by-name/lc/lc0/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ _9glenda ];
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 
 })

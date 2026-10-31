From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] lc0: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:22 +0000
Message-ID: <581583.patch.6b0be0824dae@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/6b0be0824daee55113fe227a71d1b11c8dd910fa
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

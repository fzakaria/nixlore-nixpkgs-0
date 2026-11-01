From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cod: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:29 +0000
Message-ID: <581956.patch.725d5ced97af@nixpkgs.nixlore.dev>
In-Reply-To: <581956@nixpkgs.nixlore.dev>
References: <581956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581956/commits/725d5ced97af125ee05cc85dbf3433eb87a59b68
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cod/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/cod/package.nix b/pkgs/by-name/co/cod/package.nix
index 344e9c39e8da..a6d09abb3af4 100644
--- a/pkgs/by-name/co/cod/package.nix
+++ b/pkgs/by-name/co/cod/package.nix
@@ -43,7 +43,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/dim-an/cod/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "cod";
   };
 })

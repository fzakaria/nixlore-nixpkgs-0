From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] omorfi: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:46 +0000
Message-ID: <581958.patch.4f36335fa442@nixpkgs.nixlore.dev>
In-Reply-To: <581958@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958/commits/4f36335fa442fd8c0954e4c7ac118c033abd9e9b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omorfi/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/om/omorfi/package.nix b/pkgs/by-name/om/omorfi/package.nix
index 75e2d3ba7d7f..7ebf4943e2be 100644
--- a/pkgs/by-name/om/omorfi/package.nix
+++ b/pkgs/by-name/om/omorfi/package.nix
@@ -87,7 +87,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/flammie/omorfi";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ lurkki ];
-    # Darwin build fails due to hfst not being found
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })

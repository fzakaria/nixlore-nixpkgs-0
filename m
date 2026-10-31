From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] omorfi: unbreak on darwin
Date: Sat, 31 Oct 2026 23:29:26 +0000
Message-ID: <581583.patch.f37736705c3a@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/f37736705c3ae15588c017401e8f95ce1f32ba9a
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

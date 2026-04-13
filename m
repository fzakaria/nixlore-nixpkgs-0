From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rauthy: unset meta.platforms
Date: Mon, 13 Apr 2026 10:31:07 +0000
Message-ID: <509512.patch.d448ac68923d@nixpkgs.nixlore.dev>
In-Reply-To: <509512@nixpkgs.nixlore.dev>
References: <509512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509512/commits/d448ac68923d64a8c70e994e3e18662c3baebf66
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rauthy seems to build fine on darwin as well.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ra/rauthy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index d1cb6be93d89..3c21b49cad23 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -68,7 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/sebadob/rauthy";
     changelog = "https://github.com/sebadob/rauthy/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       angelodlfrtr
       ungeskriptet

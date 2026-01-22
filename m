From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sequoia-sqop: add meta.changelog
Date: Thu, 22 Jan 2026 00:54:25 +0000
Message-ID: <482495.patch.bc69b7fe1c07@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495/commits/bc69b7fe1c07b578d28ed1ce02a1b56118c4f65a
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sqop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
index 0e9c96177161..da1c71fe3be9 100644
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ b/pkgs/by-name/se/sequoia-sqop/package.nix
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
     homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";
+    changelog = "https://gitlab.com/sequoia-pgp/sequoia-sop/-/blob/v${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "sqop";

From: "Malix" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequoia-sqop: update homepage
Date: Sun, 14 Dec 2025 23:50:24 +0000
Message-ID: <470878.patch.612883952546@nixpkgs.nixlore.dev>
In-Reply-To: <470878@nixpkgs.nixlore.dev>
References: <470878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470878/commits/6128839525463a1fb85fb6c45aa743b1d3b548e2
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sqop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
index 81569e191185..a8525c42305c 100644
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ b/pkgs/by-name/se/sequoia-sqop/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Implementation of the Stateless OpenPGP Command Line Interface using Sequoia";
-    homepage = "https://docs.sequoia-pgp.org/sqop/";
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-sop";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "sqop";

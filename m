From: "Julien DAUPHANT (DINUM)" <julien.dauphant@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: Update download URL for VeraCrypt source
Date: Mon, 24 Aug 2026 15:02:34 +0000
Message-ID: <556104.patch.e34092978e75@nixpkgs.nixlore.dev>
In-Reply-To: <556104@nixpkgs.nixlore.dev>
References: <556104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556104/commits/e34092978e759be616f472765697265ae35ae2bc
X-GitHub-Login: jdauphant-dinum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veracrypt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index 25bfcf8663b8..1eafd32acf76 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.26.29";
 
   src = fetchurl {
-    url = "https://launchpad.net/veracrypt/trunk/${finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
+    url = "https://github.com/veracrypt/VeraCrypt/releases/download/VeraCrypt_${finalAttrs.version}/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
     hash = "sha256-YIJnMeKYK0vSMeOTDoWkQ5EWljhnGhsgDFGPjItGyyo=";
   };
 

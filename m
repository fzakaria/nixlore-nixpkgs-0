From: "Julien DAUPHANT (DINUM)" <julien.dauphant@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: Update download URL for VeraCrypt source
Date: Mon, 24 Aug 2026 14:56:51 +0000
Message-ID: <556102.patch.0c70684546b1@nixpkgs.nixlore.dev>
In-Reply-To: <556102@nixpkgs.nixlore.dev>
References: <556102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556102/commits/0c70684546b150665374060b2e7657e20c75a04f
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
 

From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] softhsm: fix url
Date: Mon, 18 Aug 2025 09:23:38 +0000
Message-ID: <434683.patch.b542d37ebb3b@nixpkgs.nixlore.dev>
In-Reply-To: <434683@nixpkgs.nixlore.dev>
References: <434683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434683/commits/b542d37ebb3be5aea346faeff7ad47ac0bb9887b
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/so/softhsm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index a13d0410fa28..9a7d3746d7cf 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   postInstall = "rm -rf $out/var";
 
   meta = with lib; {
-    homepage = "https://www.opendnssec.org/softhsm";
+    homepage = "https://www.softhsm.org/";
     description = "Cryptographic store accessible through a PKCS #11 interface";
     longDescription = "
       SoftHSM provides a software implementation of a generic

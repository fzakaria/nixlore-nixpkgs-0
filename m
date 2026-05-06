From: "averyv" <avery@averyv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: enable __structuredAttrs
Date: Wed, 06 May 2026 21:46:08 +0000
Message-ID: <517450.patch.416c8cc9a08b@nixpkgs.nixlore.dev>
In-Reply-To: <517450@nixpkgs.nixlore.dev>
References: <517450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517450/commits/416c8cc9a08bf3dac7e51a1c49aea1c23a54721f
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbedtls/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mb/mbedtls/generic.nix b/pkgs/by-name/mb/mbedtls/generic.nix
index b74fe03e288e..8204cd73e95f 100644
--- a/pkgs/by-name/mb/mbedtls/generic.nix
+++ b/pkgs/by-name/mb/mbedtls/generic.nix
@@ -19,6 +19,7 @@
 stdenv.mkDerivation rec {
   pname = "mbedtls";
   inherit version;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mbed-TLS";

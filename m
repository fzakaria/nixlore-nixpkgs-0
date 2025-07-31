From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] python3Packages.python-secp256k1-cardano: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:22 +0000
Message-ID: <429859.patch.2d35c1fc391e@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/2d35c1fc391e631b64943ec76533f0ab94d4bb8a
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-secp256k1-cardano/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
index dff2950d19fd..ce5b0ad023da 100644
--- a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
+++ b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage {
     homepage = "https://github.com/OpShin/python-secp256k1";
     description = "Fork of python-secp256k1, fixing the commit hash of libsecp256k1 to a Cardano compatible version";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ aciceri ];
   };
 }

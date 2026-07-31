From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.groestlcoin-hash: fix meta.homepage URL
Date: Fri, 31 Jul 2026 14:14:49 +0000
Message-ID: <547768.patch.c603bbd890ff@nixpkgs.nixlore.dev>
In-Reply-To: <547768@nixpkgs.nixlore.dev>
References: <547768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547768/commits/c603bbd890ffa951abf9aea6cfe1d6686e93d4ce
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groestlcoin-hash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/groestlcoin-hash/default.nix b/pkgs/development/python-modules/groestlcoin-hash/default.nix
index 202e84599c9d..4806e76b6182 100644
--- a/pkgs/development/python-modules/groestlcoin-hash/default.nix
+++ b/pkgs/development/python-modules/groestlcoin-hash/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Bindings for groestl key derivation function library used in Groestlcoin";
-    homepage = "https://pypi.org/project/groestlcoin_hash/";
+    homepage = "https://github.com/Groestlcoin/groestlcoin-hash-python";
     maintainers = with lib.maintainers; [ gruve-p ];
     license = lib.licenses.mit;
   };

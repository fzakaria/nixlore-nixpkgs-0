From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.epc: clarify license
Date: Mon, 20 Jul 2026 22:04:41 +0000
Message-ID: <543991.patch.fd6b3374e8e2@nixpkgs.nixlore.dev>
In-Reply-To: <543991@nixpkgs.nixlore.dev>
References: <543991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543991/commits/fd6b3374e8e2dd3f96f433507a91917efd8067d0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/epc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/epc/default.nix b/pkgs/development/python-modules/epc/default.nix
index 97ff188a3623..0c9d9c679feb 100644
--- a/pkgs/development/python-modules/epc/default.nix
+++ b/pkgs/development/python-modules/epc/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "EPC (RPC stack for Emacs Lisp) implementation in Python";
     homepage = "https://github.com/tkf/python-epc";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
   };
 })

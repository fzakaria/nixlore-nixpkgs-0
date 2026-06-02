From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chacha20poly1305: update license
Date: Tue, 02 Jun 2026 23:19:01 +0000
Message-ID: <527328.patch.19469762502d@nixpkgs.nixlore.dev>
In-Reply-To: <527328@nixpkgs.nixlore.dev>
References: <527328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527328/commits/19469762502da6205fbd8c9b747349d7b873e866
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chacha20poly1305/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/chacha20poly1305/default.nix b/pkgs/development/python-modules/chacha20poly1305/default.nix
index e41d6e3c9657..a0d49898578c 100644
--- a/pkgs/development/python-modules/chacha20poly1305/default.nix
+++ b/pkgs/development/python-modules/chacha20poly1305/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Module that implements ChaCha20Poly1305";
     homepage = "https://github.com/ph4r05/py-chacha20poly1305";
-    license = lib.licenses.mit;
+    license = lib.licenses.lgpl21;
     maintainers = [ ];
   };
 })

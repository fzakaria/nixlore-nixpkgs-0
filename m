From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiobtclientrpc: add sniffio
Date: Sat, 24 Oct 2026 08:56:07 +0000
Message-ID: <578213.patch.46e22300b7f1@nixpkgs.nixlore.dev>
In-Reply-To: <578213@nixpkgs.nixlore.dev>
References: <578213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578213/commits/46e22300b7f1b8799f49f3d270f389474558bb41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiobtclientrpc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
index c8cb9202865f..598f779eddef 100644
--- a/pkgs/development/python-modules/aiobtclientrpc/default.nix
+++ b/pkgs/development/python-modules/aiobtclientrpc/default.nix
@@ -13,6 +13,7 @@
   python-socks,
   rencode,
   setuptools,
+  sniffio,
   tiny-proxy,
 }:
 
@@ -49,6 +50,7 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-mock
     pytestCheckHook
+    sniffio
     tiny-proxy
   ];
 

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.hap-python: remove async-timeout
Date: Tue, 06 Jan 2026 08:30:28 +0000
Message-ID: <477382.patch.1824a5af8112@nixpkgs.nixlore.dev>
In-Reply-To: <477382@nixpkgs.nixlore.dev>
References: <477382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477382/commits/1824a5af81127ae9f412c21786eb9565cef2917b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hap-python/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
index 05ef6ecc5fa5..ab59d2b8b14e 100644
--- a/pkgs/development/python-modules/hap-python/default.nix
+++ b/pkgs/development/python-modules/hap-python/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  async-timeout,
   base36,
   buildPythonPackage,
   chacha20poly1305-reuseable,
@@ -38,9 +37,6 @@ buildPythonPackage rec {
     h11
     orjson
     zeroconf
-  ]
-  ++ lib.optionals (pythonOlder "3.11") [
-    async-timeout
   ];
 
   optional-dependencies.QRCode = [

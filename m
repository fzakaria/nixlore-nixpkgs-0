From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.qtile: remove xcffib from propagatedBuildInputs
Date: Mon, 23 Mar 2026 00:14:09 +0000
Message-ID: <502350.patch.6acb86de0571@nixpkgs.nixlore.dev>
In-Reply-To: <502350@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350/commits/6acb86de05713e4e33ae1755a1fc1082ff7ca0e3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already present in dependencies
---
 pkgs/development/python-modules/qtile/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 74c7bf7752dd..eb0fd1838e1b 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -123,7 +123,6 @@ buildPythonPackage (finalAttrs: {
   propagatedBuildInputs = [
     wayland-protocols
     cffi
-    xcffib
     aiohttp
   ];
 

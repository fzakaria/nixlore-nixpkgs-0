From: "Logan Pulley" <logan@pulley.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rsa: 4.9 -> 4.9.1
Date: Mon, 28 Jul 2025 00:56:15 +0000
Message-ID: <428959.patch.160234a205cb@nixpkgs.nixlore.dev>
In-Reply-To: <428959@nixpkgs.nixlore.dev>
References: <428959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428959/commits/160234a205cbe60cd801c68c67a22dd9b3a11ac3
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index e6ae0e7fd61e..95f40baefaec 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "rsa";
-  version = "4.9";
+  version = "4.9.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";

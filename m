From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynitrokey: 0.14.0 -> 0.14.1
Date: Thu, 22 Oct 2026 15:42:08 +0000
Message-ID: <577428.patch.b9eba1d860c0@nixpkgs.nixlore.dev>
In-Reply-To: <577428@nixpkgs.nixlore.dev>
References: <577428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577428/commits/b9eba1d860c03feb206f364c526e3bb222bd9061
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index 4eec2d2f8fb9..3d6be3b35411 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "pynitrokey";
-  version = "0.14.0";
+  version = "0.14.1";
   mainProgram = "nitropy";
 in
 
@@ -35,7 +35,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q416DPGacYhm/ITPpMF2ILuQQZ4TlSFks625lAkXpnY=";
+    hash = "sha256-ZUleWvx+zRInAHf5j1gn1lLF37G/80122sG+vz6yc74=";
   };
 
   nativeBuildInputs = [ installShellFiles ];

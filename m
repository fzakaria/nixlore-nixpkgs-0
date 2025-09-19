From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nitrokey: 0.3.1 -> 0.3.2
Date: Fri, 19 Sep 2025 21:31:48 +0000
Message-ID: <444448.patch.00158821782d@nixpkgs.nixlore.dev>
In-Reply-To: <444448@nixpkgs.nixlore.dev>
References: <444448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444448/commits/00158821782d0259c68ef1a14b4a27e0fe9c81aa
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pre-condition for fixing matching nitrokey-app2 version
---
 pkgs/development/python-modules/nitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index d21635145b01..8258a73e57bd 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "nitrokey";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Lf20du+DDwMrHrC+wCXxFNG8ThBnbonx4wq7DatH4X4=";
+    hash = "sha256-JAgorA2V+WHgqtwk8fEPjdwoog7Q3xk93aKSJ0mxHkQ=";
   };
 
   disabled = pythonOlder "3.9";

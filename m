From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chai: set license
Date: Mon, 04 May 2026 10:19:06 +0000
Message-ID: <516431.patch.48a9b6027134@nixpkgs.nixlore.dev>
In-Reply-To: <516431@nixpkgs.nixlore.dev>
References: <516431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516431/commits/48a9b6027134d4fb402ce3d4dbe634e216bc0f07
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/WB-Games/chai/blob/main/LICENSE.txt
---
 pkgs/development/python-modules/chai/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/chai/default.nix b/pkgs/development/python-modules/chai/default.nix
index a45bff2e2654..907de8a8cdc9 100644
--- a/pkgs/development/python-modules/chai/default.nix
+++ b/pkgs/development/python-modules/chai/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
 
   meta = {
     description = "Mocking, stubbing and spying framework for python";
+    license = lib.licenses.bsd3;
   };
 }

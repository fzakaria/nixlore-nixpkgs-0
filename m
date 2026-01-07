From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/57] home-assistant-custom-lovelace-modules.navbar-card: 0.18.1 -> 1.3.0
Date: Wed, 07 Jan 2026 18:10:47 +0000
Message-ID: <477824.patch.5cb91bc39206@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/5cb91bc39206d2f2dad118a98281f40b0f5b84e3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.0.0
https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.1.0
https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.1.1
https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.2.0
https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.2.1
https://github.com/joseluis9595/lovelace-navbar-card/releases/tag/v1.3.0
---
 .../custom-lovelace-modules/navbar-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 1e79b62731be..1341511ebfa4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -9,13 +9,13 @@
 
 let
   pname = "navbar-card";
-  version = "0.18.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "joseluis9595";
     repo = "lovelace-navbar-card";
     tag = "v${version}";
-    hash = "sha256-uw90tm8KI7tqZwMNaRuxuIKVXhCLe0wVNisk91jLwwk=";
+    hash = "sha256-lFsQPyIMhyVHCNwRiGXVu8bMvmlfCI7KTu2Hk90agIE=";
   };
 
   # Create node_modules as a separate derivation
@@ -57,7 +57,7 @@ let
     # Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-enQSr+HAnoIk2NiuKDx4fmFnIrG0tg23QImicQqDgpk=";
+    outputHash = "sha256-3IGzPEUPVnlD/K8a3Mp53vBEkTdlvrEYNpWCA/rIBwc=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };

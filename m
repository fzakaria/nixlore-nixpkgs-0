From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linode-metadata: 0.3.1 -> 0.3.2
Date: Mon, 17 Nov 2025 22:25:54 +0000
Message-ID: <462717.patch.3b36e9cfb391@nixpkgs.nixlore.dev>
In-Reply-To: <462717@nixpkgs.nixlore.dev>
References: <462717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462717/commits/3b36e9cfb3915e67bc6a916a229c5640b03b128f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linode-metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linode-metadata/default.nix b/pkgs/development/python-modules/linode-metadata/default.nix
index 03dca820a8aa..77e67873e4ef 100644
--- a/pkgs/development/python-modules/linode-metadata/default.nix
+++ b/pkgs/development/python-modules/linode-metadata/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "linode-metadata";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchPypi {
     pname = "linode_metadata";
     inherit version;
-    hash = "sha256-EnOW3o3Y/6wzX8z4JIWqy0zSkP2iyQQfDxHBXmKt3mQ=";
+    hash = "sha256-5/tHYwP/acIdyCW1vu+zKSPywatHWwxcUNbC59TIcBc=";
   };
 
   pyproject = true;

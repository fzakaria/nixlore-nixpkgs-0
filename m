From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pinecone-client: fix build due to bad pname
Date: Thu, 23 Jul 2026 03:06:48 +0000
Message-ID: <544752.patch.befc32eff451@nixpkgs.nixlore.dev>
In-Reply-To: <544752@nixpkgs.nixlore.dev>
References: <544752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544752/commits/befc32eff451f1d7744c02a3a191c8aa78b5e295
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pinecone-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pinecone-client/default.nix b/pkgs/development/python-modules/pinecone-client/default.nix
index cd4f3df84388..871903f66127 100644
--- a/pkgs/development/python-modules/pinecone-client/default.nix
+++ b/pkgs/development/python-modules/pinecone-client/default.nix
@@ -13,7 +13,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "pinecone-client";
+  pname = "pinecone";
   version = "8.1.2";
   pyproject = true;
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopbMalloc: 0.4.9.1 -> 0.4.9.3
Date: Tue, 25 Aug 2026 14:23:58 +0000
Message-ID: <556419.patch.3bec42f75e22@nixpkgs.nixlore.dev>
In-Reply-To: <556419@nixpkgs.nixlore.dev>
References: <556419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556419/commits/3bec42f75e220bdbf2963f4bb623996195b8b13e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanopb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanopb/package.nix b/pkgs/by-name/na/nanopb/package.nix
index 3aa117b922c8..67f8dddb4cb3 100644
--- a/pkgs/by-name/na/nanopb/package.nix
+++ b/pkgs/by-name/na/nanopb/package.nix
@@ -61,13 +61,13 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "nanopb";
-    version = "0.4.9.1";
+    version = "0.4.9.3";
 
     src = fetchFromGitHub {
       owner = "nanopb";
       repo = "nanopb";
       rev = self.version;
-      hash = "sha256-bMSZZaF8egAegi3enCM+DRyxOrPoWKAKybvWsrKZEDc=";
+      hash = "sha256-4f1aX6czadKxVpPvraXtACoBwAA3y29EX120h3qAnSE=";
     };
 
     dontPatch = true;

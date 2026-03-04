From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] jflex: use https for sources
Date: Wed, 04 Mar 2026 13:15:34 +0000
Message-ID: <496560.patch.694d330f96ed@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/694d330f96eda7971733d97a39976c365b4ed75c
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/jf/jflex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jflex/package.nix b/pkgs/by-name/jf/jflex/package.nix
index 0b1adfcf1fb7..1758dd664c67 100644
--- a/pkgs/by-name/jf/jflex/package.nix
+++ b/pkgs/by-name/jf/jflex/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "1.9.1";
 
   src = fetchurl {
-    url = "http://jflex.de/release/jflex-${version}.tar.gz";
+    url = "https://jflex.de/release/jflex-${version}.tar.gz";
     sha256 = "sha256-4MHp7vkf9t8E1z+l6v8T86ArZ5/uFHTlzK4AciTfbfY=";
   };
 

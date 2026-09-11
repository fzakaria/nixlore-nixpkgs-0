From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setbfree: 0.8.16 -> 0.8.17
Date: Fri, 11 Sep 2026 17:25:39 +0000
Message-ID: <562348.patch.f8adea79b905@nixpkgs.nixlore.dev>
In-Reply-To: <562348@nixpkgs.nixlore.dev>
References: <562348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562348/commits/f8adea79b90515bfb5cd6aca9dafdcf2b275ac7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setbfree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/setbfree/package.nix b/pkgs/by-name/se/setbfree/package.nix
index d1bf4b561ed7..97f862d21427 100644
--- a/pkgs/by-name/se/setbfree/package.nix
+++ b/pkgs/by-name/se/setbfree/package.nix
@@ -15,7 +15,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.16";
+  version = "0.8.17";
 in
 stdenv.mkDerivation {
   pname = "setbfree";
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     owner = "pantherb";
     repo = "setBfree";
     rev = "v${version}";
-    hash = "sha256-bfmCNoTINFEqGKsnef8+gS8PGTAuogyikL9HzpMjKaI=";
+    hash = "sha256-MjbgN0WIZtoFjEtjYa0MkTtaub/oNSxQ0i8EedBbTGA=";
   };
 
   postPatch = ''

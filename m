From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mint-l-icons: 1.8.4 -> 1.8.5
Date: Wed, 07 Oct 2026 10:13:21 +0000
Message-ID: <571259.patch.6f069fe3bb37@nixpkgs.nixlore.dev>
In-Reply-To: <571259@nixpkgs.nixlore.dev>
References: <571259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571259/commits/6f069fe3bb37faa41bb73592af1f2eae7c3715af
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-icons/compare/0b22e7cc69f11e8472065cfc9309add51f403cfc...dbf96f024f7d06905d35edb40a7f127b8e54af65
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 64858409ae99..68e391fe3901 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -9,14 +9,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
-  version = "1.8.4";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-icons";
     # They don't really do tags, this is just a named commit.
-    rev = "0b22e7cc69f11e8472065cfc9309add51f403cfc";
-    hash = "sha256-AtCQMgSmeMV7rU6XaT42bD4DDfe5acVIxQ1JwKYQb8c=";
+    rev = "dbf96f024f7d06905d35edb40a7f127b8e54af65";
+    hash = "sha256-upUgtJ9JA0CbULSPApTemeRI/+Fz2ATXvMwb8OFs7ho=";
   };
 
   propagatedBuildInputs = [

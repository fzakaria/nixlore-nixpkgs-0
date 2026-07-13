From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-menu: 0.4.5 -> 0.6.0
Date: Mon, 13 Jul 2026 23:25:48 +0000
Message-ID: <541627.patch.cf91d1336ecd@nixpkgs.nixlore.dev>
In-Reply-To: <541627@nixpkgs.nixlore.dev>
References: <541627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541627/commits/cf91d1336ecd302995dbd68d6f98f9f349730bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-menu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
index 930ad053107b..5fdaeb396314 100644
--- a/pkgs/by-name/bi/bitwarden-menu/package.nix
+++ b/pkgs/by-name/bi/bitwarden-menu/package.nix
@@ -6,13 +6,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bitwarden-menu";
-  version = "0.4.5";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bitwarden_menu";
     inherit (finalAttrs) version;
-    hash = "sha256-vUlNqSVdGhfN5WjDjf1ub32Y2WoBndIdFzfCNwo5+Vg=";
+    hash = "sha256-M0OsqvXlJcuClb1Bg9U06wKkPVeGAj6b+0TiUEmTbSg=";
   };
 
   nativeBuildInputs = with python3Packages; [

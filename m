From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extensions-cli: 0.10.8 -> 0.11.0
Date: Mon, 02 Mar 2026 03:41:05 +0000
Message-ID: <495694.patch.b6433302d1ce@nixpkgs.nixlore.dev>
In-Reply-To: <495694@nixpkgs.nixlore.dev>
References: <495694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495694/commits/b6433302d1cecb8aaf896bf40278ad209073e4c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-extensions-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-extensions-cli/package.nix b/pkgs/by-name/gn/gnome-extensions-cli/package.nix
index 374c556816b9..88bacdf17d59 100644
--- a/pkgs/by-name/gn/gnome-extensions-cli/package.nix
+++ b/pkgs/by-name/gn/gnome-extensions-cli/package.nix
@@ -8,13 +8,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gnome-extensions-cli";
-  version = "0.10.8";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "gnome_extensions_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-Tnf8BbW9u7d19ZtGTdMVHa6azbKekYRGOPEPNiB+y00=";
+    hash = "sha256-5OL0ma17rXA+USDATVQXO3ORWDAwoGB3x85BSIsRapY=";
   };
 
   nativeBuildInputs = [

From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extensions-cli: 0.10.8 -> 0.11.0
Date: Sun, 29 Mar 2026 20:38:11 +0000
Message-ID: <504800.patch.2a564467d5da@nixpkgs.nixlore.dev>
In-Reply-To: <504800@nixpkgs.nixlore.dev>
References: <504800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504800/commits/2a564467d5dadf22ebabef4d377c5255af6c107e
X-GitHub-Login: dylanmtaylor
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

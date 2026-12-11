From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insulator2: 2.14.0 -> 2.14.1
Date: Fri, 11 Dec 2026 03:41:13 +0000
Message-ID: <600609.patch.cdc6ce73ebb8@nixpkgs.nixlore.dev>
In-Reply-To: <600609@nixpkgs.nixlore.dev>
References: <600609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600609/commits/cdc6ce73ebb87bb11d0efced41287d60193af077
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insulator2/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 7e91caa52c9b..8bd50b2d7718 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -20,19 +20,20 @@
   libsoup_3,
   openssl,
   curl,
+  sqlite,
 
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "insulator2";
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromGitHub {
     owner = "andrewinci";
     repo = "insulator2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QCoDiFEgVuF/+MqgzcMTXqjC/nDA+A2v3l01kZyviDs=";
+    hash = "sha256-hxyElTqkifPSliJMm6fqKTbi0q01n8Bi41Pu05B892M=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/andrewinci/insulator2/blob/main/package.json#L105
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     webkitgtk_4_1
     curl
+    sqlite
   ];
 
   env.OPENSSL_NO_VENDOR = 1;

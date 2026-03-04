From: "VZstless" <vzstless@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coccinelle: 1.3.0 -> 1.3.1
Date: Wed, 04 Mar 2026 06:24:12 +0000
Message-ID: <496490.patch.3a7d8a948483@nixpkgs.nixlore.dev>
In-Reply-To: <496490@nixpkgs.nixlore.dev>
References: <496490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496490/commits/3a7d8a9484831e470d47caeeb20088d655f06516
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coccinelle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
index 5d5a7e81407b..74b046f75557 100644
--- a/pkgs/development/tools/misc/coccinelle/default.nix
+++ b/pkgs/development/tools/misc/coccinelle/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coccinelle";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     repo = "coccinelle";
     rev = finalAttrs.version;
     owner = "coccinelle";
-    hash = "sha256-be95cuFP6bAdpCT0Z9zBAx9cc3gYuuXAmHYaI/bmyTE=";
+    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
   };
 
   nativeBuildInputs = with ocamlPackages; [

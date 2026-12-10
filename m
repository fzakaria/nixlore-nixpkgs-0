From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyphen: 2.8.9 -> 2.8.10
Date: Thu, 10 Dec 2026 21:38:18 +0000
Message-ID: <600509.patch.258a253cdd04@nixpkgs.nixlore.dev>
In-Reply-To: <600509@nixpkgs.nixlore.dev>
References: <600509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600509/commits/258a253cdd0424ea6e1f757376dee8f51c9f85fe
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/hunspell/hyphen/releases/tag/v2.8.10
---
 pkgs/by-name/hy/hyphen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyphen/package.nix b/pkgs/by-name/hy/hyphen/package.nix
index 1be6ebb50247..078725ddfd7d 100644
--- a/pkgs/by-name/hy/hyphen/package.nix
+++ b/pkgs/by-name/hy/hyphen/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyphen";
-  version = "2.8.9";
+  version = "2.8.10";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hunspell";
     repo = "hyphen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F7PJQjEiE5t5i1gi5B8wzrwAJQl8FWzopRA8uDsaZBc=";
+    hash = "sha256-WHxAgxvgLkzHQHwTx/ExUupZ4iIt61v+a3GNeut7gEE=";
   };
 
   enableParallelBuilding = true;

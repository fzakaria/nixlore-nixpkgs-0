From: "Tyler" <Tyler@nilsonintegrations.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adding system variable
Date: Sun, 09 Aug 2026 17:48:17 +0000
Message-ID: <550859.patch.1eac4d05c223@nixpkgs.nixlore.dev>
In-Reply-To: <550859@nixpkgs.nixlore.dev>
References: <550859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550859/commits/1eac4d05c2239efed13354b17467bea5e6ee42a2
X-GitHub-Login: TylerNilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium-browser/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helium-browser/package.nix b/pkgs/by-name/he/helium-browser/package.nix
index f51a7b67d70b..016af3c89da1 100644
--- a/pkgs/by-name/he/helium-browser/package.nix
+++ b/pkgs/by-name/he/helium-browser/package.nix
@@ -22,6 +22,7 @@
 let
   pname = "helium-browser";
   version = "0.15.2.1";
+  system = "x86_64_linux";
 
   myBuildInputs = [
     glib
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
   inherit pname version;
 
   src = fetchurl {
-    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64_linux.tar.xz";
+    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-${system}.tar.xz";
     sha256 = "sha256-+Bw3Ty77cLQA8nBhx1gjyXFUjBbn4RMTU/D9Fc9DaKw=";
   };
 

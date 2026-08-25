From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifast: 25.08 -> 26.01
Date: Tue, 25 Aug 2026 20:17:23 +0000
Message-ID: <556521.patch.836b7b45904e@nixpkgs.nixlore.dev>
In-Reply-To: <556521@nixpkgs.nixlore.dev>
References: <556521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556521/commits/836b7b45904e02177ef9359e60d3a417568311b9
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index aae9e9377e61..8ea112b96251 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -44,7 +44,7 @@ let
   '';
 
   pname = "verifast";
-  version = "25.08";
+  version = "26.01";
 
 in
 stdenv.mkDerivation (
@@ -53,7 +53,7 @@ stdenv.mkDerivation (
     srcs = {
       x86_64-linux = fetchurl {
         url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-linux.tar.gz";
-        hash = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
+        hash = "sha256-98sxa0gsURP+ZYAdRP8tLbFJC+B8LQXx3uNUfErag5A=";
       };
       aarch64-darwin = fetchurl {
         url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-macos-aarch.tar.gz";

From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uni-vga: set pname
Date: Tue, 03 Feb 2026 23:09:01 +0000
Message-ID: <486743.patch.477955de6385@nixpkgs.nixlore.dev>
In-Reply-To: <486743@nixpkgs.nixlore.dev>
References: <486743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486743/commits/477955de6385ed1b3b98cca9513aed8a265e5828
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni-vga/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index a2b8a12da10f..5295e49b1fe2 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -11,7 +11,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "uni-vga";
+  pname = "uni-vga";
+  version = "0-unstable-2002-10-31";
 
   src = fetchurl {
     url = "http://www.inp.nsk.su/~bolkhov/files/fonts/univga/uni-vga.tgz";

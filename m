From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] binaryninja-free: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:04:57 +0000
Message-ID: <568021.patch.98e3fe07554d@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/98e3fe07554d167cd84624be5a4a3f9db41b0d31
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index a1cedae0593e..05a35d915838 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -102,7 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     }";
     description = "Interactive decompiler, disassembler, debugger";
     homepage = "https://binary.ninja/";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "binary-ninja";
       fullName = "Binary Ninja Free Software License";
       url = "https://docs.binary.ninja/about/license.html#free-license";
       free = false;

From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] diffoscope: use OCaml 5.4
Date: Thu, 20 Aug 2026 06:39:31 +0000
Message-ID: <554609.patch.1cf097327e22@nixpkgs.nixlore.dev>
In-Reply-To: <554609@nixpkgs.nixlore.dev>
References: <554609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554609/commits/1cf097327e228409ac8324c4f070eb6419265190
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index f4b67f67e7e1..f85b8f677e11 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -50,7 +50,7 @@
   lz4,
   lzip,
   mono,
-  ocaml,
+  ocaml-ng,
   odt2txt,
   oggvideotools,
   openssh,
@@ -231,7 +231,7 @@ python.pkgs.buildPythonApplication rec {
         libcaca
         llvm
         mono
-        ocaml
+        ocaml-ng.ocamlPackages_5_4.ocaml
         odt2txt
         oggvideotools
         openssh

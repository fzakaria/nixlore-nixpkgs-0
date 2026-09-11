From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapWithXFileSearchPathHook: add license
Date: Fri, 11 Sep 2026 03:27:24 +0000
Message-ID: <562111.patch.b46aa8d28dab@nixpkgs.nixlore.dev>
In-Reply-To: <562111@nixpkgs.nixlore.dev>
References: <562111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562111/commits/b46aa8d28dab4d9ecd1b6bf63b36e027820d59d1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix b/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
index aaf2c326aa05..05c1d2bb8cad 100644
--- a/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
+++ b/pkgs/by-name/wr/wrapWithXFileSearchPathHook/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   makeBinaryWrapper,
   makeSetupHook,
   writeScript,
@@ -9,6 +10,7 @@ makeSetupHook
   {
     name = "wrapWithXFileSearchPathHook";
     propagatedBuildInputs = [ makeBinaryWrapper ];
+    meta.license = lib.licenses.mit;
   }
   (
     writeScript "wrapWithXFileSearchPathHook.sh" ''

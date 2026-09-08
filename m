From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jing-trang: add license
Date: Tue, 08 Sep 2026 19:09:41 +0000
Message-ID: <561382.patch.585d01daf28d@nixpkgs.nixlore.dev>
In-Reply-To: <561382@nixpkgs.nixlore.dev>
References: <561382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561382/commits/585d01daf28d1203fd4e16ea9cb092253a66ea8e
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jing-trang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jing-trang/package.nix b/pkgs/by-name/ji/jing-trang/package.nix
index 8e03b7f8d8e1..ec92b36b561a 100644
--- a/pkgs/by-name/ji/jing-trang/package.nix
+++ b/pkgs/by-name/ji/jing-trang/package.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
       binaryBytecode # source bundles dependencies as jars
     ];
     maintainers = [ lib.maintainers.bjornfor ];
+    license = lib.licenses.bsd3;
   };
 })

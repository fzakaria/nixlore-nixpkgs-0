From: =?utf-8?q?Anna_Fr=C3=BChling?= <git@annafruehling.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cobang: add python dependency typing_extensions
Date: Mon, 18 May 2026 11:04:31 +0000
Message-ID: <521537.patch.ed775bb58f16@nixpkgs.nixlore.dev>
In-Reply-To: <521537@nixpkgs.nixlore.dev>
References: <521537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521537/commits/ed775bb58f16248befc63afd35870e02c936183b
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://github.com/hongquan/CoBang/commit/207668d772d8ac1134dee17cf32d4d8f329cd863
---
 pkgs/by-name/co/cobang/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 226166c7f4da..a359d7546564 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -59,6 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pygobject3
     python-zbar
     qrcode
+    typing-extensions
   ];
 
   # Wrapping this manually for SVG recognition

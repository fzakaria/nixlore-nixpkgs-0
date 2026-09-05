From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.retryhttp: fix license
Date: Sat, 05 Sep 2026 00:16:42 +0000
Message-ID: <560052.patch.b48137870380@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/b4813787038071356ebeb58b1337b705c3a06fd4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/retryhttp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/retryhttp/default.nix b/pkgs/development/python-modules/retryhttp/default.nix
index 649d67e0218f..2bedeacdb3e0 100644
--- a/pkgs/development/python-modules/retryhttp/default.nix
+++ b/pkgs/development/python-modules/retryhttp/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     description = "Retry potentially transient HTTP errors in Python";
     homepage = "https://github.com/austind/retryhttp";
     changelog = "https://github.com/austind/retryhttp/releases/tag/release%2Fv${version}";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ taranarmo ];
   };
 }

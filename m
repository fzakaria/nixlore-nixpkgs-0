From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/58] python3Packages.parquet: correct license to Apache-2.0
Date: Sat, 26 Sep 2026 23:29:27 +0000
Message-ID: <567277.patch.06b96b191c60@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/06b96b191c60605ff37aa0311baf74e606684a43
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parquet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parquet/default.nix b/pkgs/development/python-modules/parquet/default.nix
index f4c4f0a4c535..4cac015ee80b 100644
--- a/pkgs/development/python-modules/parquet/default.nix
+++ b/pkgs/development/python-modules/parquet/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     description = "Python implementation of the parquet columnar file format";
     homepage = "https://github.com/jcrobak/parquet-python";
     changelog = "https://github.com/jcrobak/parquet-python/releases/tag/${src.tag}";
-    license = lib.licenses.bsd2;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "parquet";
   };

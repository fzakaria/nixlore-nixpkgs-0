From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyspread: 2.4 -> 2.4.5
Date: Thu, 02 Apr 2026 12:59:55 +0000
Message-ID: <506015.patch.b53e4966a10a@nixpkgs.nixlore.dev>
In-Reply-To: <506015@nixpkgs.nixlore.dev>
References: <506015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506015/commits/b53e4966a10a396578f16ac8e3ec3f7dd7bbfdfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyspread/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyspread/package.nix b/pkgs/by-name/py/pyspread/package.nix
index b1fb839f95df..ab6706468ad8 100644
--- a/pkgs/by-name/py/pyspread/package.nix
+++ b/pkgs/by-name/py/pyspread/package.nix
@@ -9,12 +9,12 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyspread";
-  version = "2.4";
+  version = "2.4.5";
 
   src = fetchPypi {
     pname = "pyspread";
     inherit (finalAttrs) version;
-    hash = "sha256-MZlR2Rap5oMRfCmswg9W//FYFkSEki7eyMNhLoGZgJM=";
+    hash = "sha256-7Nurn9OmK6LEz5TT543JUYKc/LjpkwfN/7r0ebS1PfY=";
   };
 
   pyproject = true;

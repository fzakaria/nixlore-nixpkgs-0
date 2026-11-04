From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msoffcrypto-tool: 6.0.0 -> 6.1.0
Date: Wed, 04 Nov 2026 01:50:34 +0000
Message-ID: <582953.patch.5fae06d03d5b@nixpkgs.nixlore.dev>
In-Reply-To: <582953@nixpkgs.nixlore.dev>
References: <582953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582953/commits/5fae06d03d5b2d622407389b242c02a8de2b73f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msoffcrypto-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msoffcrypto-tool/default.nix b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
index 2c643f134bb3..6bace9d5e2e1 100644
--- a/pkgs/development/python-modules/msoffcrypto-tool/default.nix
+++ b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msoffcrypto-tool";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolze";
     repo = "msoffcrypto-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qhnQXLkEeMfuPl2FJGX19M2B+StlzGU/wHgmRn9jcxc=";
+    hash = "sha256-cMFtmSeozq6fQTkFY0e4N9zPzZcVecMaQWb1naLFj1A=";
   };
 
   build-system = [ poetry-core ];

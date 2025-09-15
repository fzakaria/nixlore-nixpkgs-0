From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] fixup! python3Packages.types-aiobotocore: 3.1.0 -> 3.1.1
Date: Mon, 15 Sep 2025 03:53:15 +0000
Message-ID: <443053.patch.a3c07c74780a@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/a3c07c74780a12bb4df96e934c9e05effbb93f0b
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiobotocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index 2d0045a71084..dc1d07992c2e 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -10,9 +10,9 @@
   multidict,
   urllib3,
   wrapt,
+  anyio,
   dill,
   moto,
-  pytest-asyncio,
   time-machine,
   werkzeug,
   awscli,
@@ -60,9 +60,9 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    anyio
     dill
     moto
-    pytest-asyncio
     time-machine
     werkzeug
     pytestCheckHook

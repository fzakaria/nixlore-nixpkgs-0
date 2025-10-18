From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.web3: use default pytest-asyncio
Date: Sat, 18 Oct 2025 05:20:46 +0000
Message-ID: <453119.patch.801909fac33d@nixpkgs.nixlore.dev>
In-Reply-To: <453119@nixpkgs.nixlore.dev>
References: <453119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453119/commits/801909fac33d3b624274022fb675164313679350
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/web3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 4be5d827d9e9..79c6e2c7bfb5 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -30,7 +30,7 @@
   flaky,
   hypothesis,
   py-evm,
-  pytest-asyncio_0_21,
+  pytest-asyncio,
   pytest-mock,
   pytest-xdist,
   pytestCheckHook,
@@ -85,7 +85,7 @@ buildPythonPackage rec {
     flaky
     hypothesis
     py-evm
-    pytest-asyncio_0_21
+    pytest-asyncio
     pytest-mock
     pytest-xdist
     pytestCheckHook

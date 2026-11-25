From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-retry: 0.9.9.20260408 -> 0.9.9.20261122
Date: Wed, 25 Nov 2026 11:01:18 +0000
Message-ID: <592988.patch.74e07515b087@nixpkgs.nixlore.dev>
In-Reply-To: <592988@nixpkgs.nixlore.dev>
References: <592988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592988/commits/74e07515b087e73561dbac4f95ebac15a19b63c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-retry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-retry/default.nix b/pkgs/development/python-modules/types-retry/default.nix
index 2af0b8c7009f..3212280bf16f 100644
--- a/pkgs/development/python-modules/types-retry/default.nix
+++ b/pkgs/development/python-modules/types-retry/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-retry";
-  version = "0.9.9.20260408";
+  version = "0.9.9.20261122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_retry";
     inherit (finalAttrs) version;
-    hash = "sha256-P5j6YuwCdEk4P1wBnM6sx4TB26tHYJid2rQh97hAfZI=";
+    hash = "sha256-+0bOq4Zpkd6ONjVuCkA/43rdymu1ev0OdmyKkRflTmM=";
   };
 
   build-system = [ setuptools ];

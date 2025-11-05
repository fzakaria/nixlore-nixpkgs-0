From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.19.3 -> 2.20.0
Date: Wed, 05 Nov 2025 14:49:53 +0000
Message-ID: <458843.patch.ebd76f0642f2@nixpkgs.nixlore.dev>
In-Reply-To: <458843@nixpkgs.nixlore.dev>
References: <458843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458843/commits/ebd76f0642f2b8cff6d1e2360ca7a6cd69d48d19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index d295105a6ef5..acc19bfbeedc 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   pname = "ansible-core";
   # IMPORTANT: When bumping the minor version (2.XX.0 - the XX), please update pinned package in pkgs/top-level/all-packages.nix
   # There are pinned packages called ansible_2_XX, create a new one with the previous minor version and then update the version here
-  version = "2.19.3";
+  version = "2.20.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-JDppZpoAe+B5Q2C8RHf3DgEozgCR3Dr0xcuBxqRm9XM=";
+    hash = "sha256-zXP68ooFbJM7we7o9mq1l+fscwnULIpuXW5ClMSni1Q=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through

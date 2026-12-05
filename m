From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-retry: 0.9.9.20261122 -> 0.9.9.20261202
Date: Sat, 05 Dec 2026 07:16:48 +0000
Message-ID: <597826.patch.3746f55e29ff@nixpkgs.nixlore.dev>
In-Reply-To: <597826@nixpkgs.nixlore.dev>
References: <597826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597826/commits/3746f55e29ff5c2692b39ac60ba3edc82daed397
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-retry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-retry/default.nix b/pkgs/development/python-modules/types-retry/default.nix
index 3212280bf16f..e35f85ec6a43 100644
--- a/pkgs/development/python-modules/types-retry/default.nix
+++ b/pkgs/development/python-modules/types-retry/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-retry";
-  version = "0.9.9.20261122";
+  version = "0.9.9.20261202";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_retry";
     inherit (finalAttrs) version;
-    hash = "sha256-+0bOq4Zpkd6ONjVuCkA/43rdymu1ev0OdmyKkRflTmM=";
+    hash = "sha256-PDQFhEAA+FQ0apir/+kk0MRRgHKs9LDKIxI6UBV4Wp8=";
   };
 
   build-system = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcsuper: 2.1.3 -> 2.1.4
Date: Tue, 27 Oct 2026 09:54:46 +0000
Message-ID: <579604.patch.e174bda93e55@nixpkgs.nixlore.dev>
In-Reply-To: <579604@nixpkgs.nixlore.dev>
References: <579604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579604/commits/e174bda93e55759d63d7b1d81a62782815527c9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcsuper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qc/qcsuper/package.nix b/pkgs/by-name/qc/qcsuper/package.nix
index ae973fd01d6f..d57d96636c1a 100644
--- a/pkgs/by-name/qc/qcsuper/package.nix
+++ b/pkgs/by-name/qc/qcsuper/package.nix
@@ -15,7 +15,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qcsuper";
-  version = "2.1.3";
+  version = "2.1.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "P1sec";
     repo = "QCSuper";
     tag = finalAttrs.version;
-    hash = "sha256-fsIbtfbFRrUomgUWeFIZnMIJ7XTAa3JLvyuZabfEtb4=";
+    hash = "sha256-e2Mb3hGTIl8TYPBEB0qlrb0Q9LA21hlIpgMIzfHuzvI=";
   };
 
   build-system = [ poetry-core ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snakemake-interface-report-plugins: 1.3.0 -> 2.0.1
Date: Fri, 13 Mar 2026 12:07:27 +0000
Message-ID: <499533.patch.3d095d5602af@nixpkgs.nixlore.dev>
In-Reply-To: <499533@nixpkgs.nixlore.dev>
References: <499533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499533/commits/3d095d5602af02fb7592b95d72216297d305e8d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../snakemake-interface-report-plugins/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-interface-report-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-report-plugins/default.nix
index d4400ce99643..4eb7bdcfbc5d 100644
--- a/pkgs/development/python-modules/snakemake-interface-report-plugins/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-report-plugins/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "snakemake-interface-report-plugins";
-  version = "1.3.0";
+  version = "2.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "snakemake";
     repo = "snakemake-interface-report-plugins";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3ugEmdO1dcusKXXBZBRszlZXX5fhJyYSSF5Uj5CKJkQ=";
+    hash = "sha256-DnPgM+VESlZTBGKDpt2f/TKVYDdA5uKkoon1rnDca2Y=";
   };
 
   build-system = [

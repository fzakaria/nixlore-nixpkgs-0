From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-02-05 -> 0-unstable-2026-02-25
Date: Fri, 27 Feb 2026 19:04:18 +0000
Message-ID: <494910.patch.a107d1b331ed@nixpkgs.nixlore.dev>
In-Reply-To: <494910@nixpkgs.nixlore.dev>
References: <494910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494910/commits/a107d1b331edc7c453fdaf3ee85eba4e207efdac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 868fb32ebf12..87ef4af2c23c 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-02-05";
+  version = "0-unstable-2026-02-25";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "c0e3f92cbf15fdf985ac7dba9ed9edb320bda8f1";
-    hash = "sha256-TUAKHK/kxQHFpOGYP56lv4PmnfpkXFUY60BBZusV7b8=";
+    rev = "60758d872c6444a840de1263f94418ddc91a7005";
+    hash = "sha256-f9pIY0/Be0zBb0flTT16e/4HzMwiJb557FqyMW9Q0rc=";
   };
 
   pyproject = true;

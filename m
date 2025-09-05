From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.zcc-helper: add meta.changelog
Date: Fri, 05 Sep 2025 08:07:07 +0000
Message-ID: <440355.patch.56995e3ed9c5@nixpkgs.nixlore.dev>
In-Reply-To: <440355@nixpkgs.nixlore.dev>
References: <440355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440355/commits/56995e3ed9c5287ce7aedb319b75b7da7e5fcf2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zcc-helper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/zcc-helper/default.nix b/pkgs/development/python-modules/zcc-helper/default.nix
index 6b9d2c520bf7..24c365ebf001 100644
--- a/pkgs/development/python-modules/zcc-helper/default.nix
+++ b/pkgs/development/python-modules/zcc-helper/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://bitbucket.org/mark_hannon/zcc/src/${src.rev}/CHANGELOG.md";
     description = "ZIMI ZCC helper module";
     homepage = "https://bitbucket.org/mark_hannon/zcc";
     license = lib.licenses.mit;

From: "toohbias" <db2tbo@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icdiff: fix meta.mainProgram warning
Date: Wed, 23 Sep 2026 18:32:27 +0000
Message-ID: <566286.patch.15915e8d3741@nixpkgs.nixlore.dev>
In-Reply-To: <566286@nixpkgs.nixlore.dev>
References: <566286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566286/commits/15915e8d374181896b7b6088c1eaaea538428f0b
X-GitHub-Login: toohbias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icdiff/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/icdiff/default.nix b/pkgs/development/python-modules/icdiff/default.nix
index 10f144ce1df4..260df2f63ac3 100644
--- a/pkgs/development/python-modules/icdiff/default.nix
+++ b/pkgs/development/python-modules/icdiff/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/jeffkaufman/icdiff";
     changelog = "https://github.com/jeffkaufman/icdiff/releases/tag/release-${version}/CHANGELOG.md";
     license = lib.licenses.psfl;
+    mainProgram = "icdiff";
     maintainers = with lib.maintainers; [ philiptaron ];
   };
 }

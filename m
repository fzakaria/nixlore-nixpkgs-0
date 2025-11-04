From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.multimethod: fix meta.changelog
Date: Tue, 04 Nov 2025 11:47:53 +0000
Message-ID: <458437.patch.dc78a21c3b27@nixpkgs.nixlore.dev>
In-Reply-To: <458437@nixpkgs.nixlore.dev>
References: <458437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458437/commits/dc78a21c3b277db09c520a071213a270a237f27f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multimethod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
index 5f1fa004f08b..b26a7b0829f1 100644
--- a/pkgs/development/python-modules/multimethod/default.nix
+++ b/pkgs/development/python-modules/multimethod/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Multiple argument dispatching";
     homepage = "https://coady.github.io/multimethod/";
-    changelog = "https://github.com/coady/multimethod/tree/${src.tag}#changes";
+    changelog = "https://github.com/coady/multimethod/blob/${src.tag}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = [ ];
   };

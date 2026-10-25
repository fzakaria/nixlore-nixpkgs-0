From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wikipedia: add theobori as maintainer
Date: Sun, 25 Oct 2026 11:21:55 +0000
Message-ID: <578755.patch.35c8223fa172@nixpkgs.nixlore.dev>
In-Reply-To: <578755@nixpkgs.nixlore.dev>
References: <578755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578755/commits/35c8223fa172b54aae8728e4527615ec1f457e67
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wikipedia/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wikipedia/default.nix b/pkgs/development/python-modules/wikipedia/default.nix
index 1a557a8c1b4d..274cf51768fe 100644
--- a/pkgs/development/python-modules/wikipedia/default.nix
+++ b/pkgs/development/python-modules/wikipedia/default.nix
@@ -35,6 +35,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/goldsmith/Wikipedia";
     changelog = "https://github.com/goldsmith/Wikipedia/blob/master/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      natsukium
+      theobori
+    ];
   };
 })

From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.choreographer: add sarahec as maintainer
Date: Sat, 17 Oct 2026 20:33:57 +0000
Message-ID: <575385.patch.d0ba0560c243@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/d0ba0560c2430a060ca2bbd50df5b75580be0e7e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/choreographer/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/choreographer/default.nix b/pkgs/development/python-modules/choreographer/default.nix
index 53ecaaf6fa2d..27aa59c8bfaf 100644
--- a/pkgs/development/python-modules/choreographer/default.nix
+++ b/pkgs/development/python-modules/choreographer/default.nix
@@ -48,6 +48,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/plotly/choreographer";
     changelog = "https://github.com/plotly/choreographer/blob/${finalAttrs.src.tag}/CHANGELOG.txt";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      sarahec
+    ];
   };
 })

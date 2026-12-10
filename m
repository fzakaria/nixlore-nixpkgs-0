From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cython: add sarahec as maintainer
Date: Thu, 10 Dec 2026 20:08:58 +0000
Message-ID: <600479.patch.05bd95901bab@nixpkgs.nixlore.dev>
In-Reply-To: <600479@nixpkgs.nixlore.dev>
References: <600479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600479/commits/05bd95901babca03dbd3d475fc9200985bcafa10
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 41e5c0b8606e..d41aef6c60e6 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -122,7 +122,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/cython/cython/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.asl20;
     mainProgram = "cython";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
 })
 # TODO: investigate recursive loop when doCheck is true

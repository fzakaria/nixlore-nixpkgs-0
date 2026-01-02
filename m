From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.torchtune: add sarahec as maintainer
Date: Fri, 02 Jan 2026 23:09:56 +0000
Message-ID: <476411.patch.5aa96b42c1dc@nixpkgs.nixlore.dev>
In-Reply-To: <476411@nixpkgs.nixlore.dev>
References: <476411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476411/commits/5aa96b42c1dc6a4a8c6e28bdb5f18ee6fcac03b8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 900597719ea94aa8ce13fbdc5688e49986cb4f8b)
---
 pkgs/development/python-modules/torchtune/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
index df55b169f30c..7e14bd087537 100644
--- a/pkgs/development/python-modules/torchtune/default.nix
+++ b/pkgs/development/python-modules/torchtune/default.nix
@@ -121,6 +121,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/meta-pytorch/torchtune";
     changelog = "https://github.com/meta-pytorch/torchtune/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      sarahec
+    ];
   };
 }

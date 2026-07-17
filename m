From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.beets-filetote: add returntoreality as maintainer
Date: Fri, 17 Jul 2026 11:30:57 +0000
Message-ID: <542921.patch.7b2b8435a19b@nixpkgs.nixlore.dev>
In-Reply-To: <542921@nixpkgs.nixlore.dev>
References: <542921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542921/commits/7b2b8435a19b0ea20c788015a2388f02cea19d89
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f063025b9b8a6cc469869afb0e4db9903c68647)
---
 pkgs/development/python-modules/beets-filetote/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 9daa84a5674c..b9a70cfb93b7 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -80,7 +80,10 @@ buildPythonPackage (finalAttrs: {
     description = "Beets plugin to move non-music files during the import process";
     homepage = "https://github.com/gtronset/beets-filetote";
     changelog = "https://github.com/gtronset/beets-filetote/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ dansbandit ];
+    maintainers = with lib.maintainers; [
+      dansbandit
+      returntoreality
+    ];
     license = lib.licenses.mit;
     inherit (beets-minimal.meta) platforms;
   };

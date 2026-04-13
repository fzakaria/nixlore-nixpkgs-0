From: "Jay Turner" <jaynicholasturner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gitkraken: fix syntax
Date: Mon, 13 Apr 2026 11:44:14 +0000
Message-ID: <509534.patch.d1873d4c702d@nixpkgs.nixlore.dev>
In-Reply-To: <509534@nixpkgs.nixlore.dev>
References: <509534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509534/commits/d1873d4c702de2cc40e0ca9ea6f91573460e7179
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/gi/gitkraken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 2d24fe3b2010..5d8e3fef06f6 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -211,9 +211,9 @@ let
       if [ -e nodegit-x64-ubuntu-20.node ]; then
         nodegitBinary=nodegit-x64-ubuntu-20
       fi
-      mv ''${nodegitBinary}.node ''${nodegitBinary}-ssl-1.1.1.node
-      mv ''${nodegitBinary}-ssl-static.node ''${nodegitBinary}.node
-      chmod 755 ''${nodegitBinary}.node
+      mv $nodegitBinary.node $nodegitBinary-ssl-1.1.1.node
+      mv $nodegitBinary-ssl-static.node $nodegitBinary.node
+      chmod 755 $nodegitBinary.node
       popd
 
       # Devendor bundled git

From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] audiobookshelf.updateScript: fix dependencies
Date: Wed, 03 Dec 2025 19:04:05 +0000
Message-ID: <467559.patch.7244336954d2@nixpkgs.nixlore.dev>
In-Reply-To: <467559@nixpkgs.nixlore.dev>
References: <467559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467559/commits/7244336954d2e162827b158aba35b52d7cfc3c88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7629ac374aaa01e996688ebf864245d608fa560e)
---
 pkgs/by-name/au/audiobookshelf/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audiobookshelf/update.sh b/pkgs/by-name/au/audiobookshelf/update.sh
index 5495f310b7b8..b5a0e08d569b 100755
--- a/pkgs/by-name/au/audiobookshelf/update.sh
+++ b/pkgs/by-name/au/audiobookshelf/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk nix-prefetch nix-prefetch-git common-updater-scripts jq prefetch-npm-deps
+#!nix-shell -i bash -p curl gnused nix-prefetch-git common-updater-scripts jq prefetch-npm-deps ripgrep
 
 set -euo pipefail
 

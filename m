From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codebuff: fix update script
Date: Mon, 02 Mar 2026 23:56:55 +0000
Message-ID: <496018.patch.3d65ddfc5c55@nixpkgs.nixlore.dev>
In-Reply-To: <496018@nixpkgs.nixlore.dev>
References: <496018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496018/commits/3d65ddfc5c554e20c532fd9d67003c3f304d73f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no npm in nodePackages anymore.
---
 pkgs/by-name/co/codebuff/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codebuff/update.sh b/pkgs/by-name/co/codebuff/update.sh
index 42d231f07b65..c37afd4acb79 100755
--- a/pkgs/by-name/co/codebuff/update.sh
+++ b/pkgs/by-name/co/codebuff/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nodePackages.npm nix-update
+#!nix-shell -i bash -p nodejs nix-update
 
 set -euo pipefail
 

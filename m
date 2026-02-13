From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: remove dependency on nodePackages
Date: Fri, 13 Feb 2026 07:34:12 +0000
Message-ID: <490034.patch.bbec385a1136@nixpkgs.nixlore.dev>
In-Reply-To: <490034@nixpkgs.nixlore.dev>
References: <490034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490034/commits/bbec385a113610c3cfc1e739def0de10efbe279b
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/update.sh b/pkgs/by-name/am/amp-cli/update.sh
index 07c32a5e35be..6bc4baf55545 100755
--- a/pkgs/by-name/am/amp-cli/update.sh
+++ b/pkgs/by-name/am/amp-cli/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nodePackages.npm nix-update
+#!nix-shell -i bash -p nodejs nix-update
 
 set -euo pipefail
 

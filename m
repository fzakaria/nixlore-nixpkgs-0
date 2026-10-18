From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] php-cs-fixer: don't reference php82
Date: Sun, 18 Oct 2026 21:40:47 +0000
Message-ID: <575757.patch.ee58286e1323@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/ee58286e1323703c3262ec0172a9f9d68028bf5a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/php-cs-fixer/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/php-cs-fixer/update.sh b/pkgs/development/php-packages/php-cs-fixer/update.sh
index 1be73ee41aaf..61fec381e298 100755
--- a/pkgs/development/php-packages/php-cs-fixer/update.sh
+++ b/pkgs/development/php-packages/php-cs-fixer/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq php82.packages.composer nix-update coreutils
+#!nix-shell -i bash -p curl jq php85.packages.composer nix-update coreutils
 
 set -eou pipefail
 

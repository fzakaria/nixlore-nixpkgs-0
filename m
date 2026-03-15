From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wireguard-tools: fix update script
Date: Sun, 15 Mar 2026 13:42:34 +0000
Message-ID: <500067.patch.8ee8f199d413@nixpkgs.nixlore.dev>
In-Reply-To: <500067@nixpkgs.nixlore.dev>
References: <500067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500067/commits/8ee8f199d41395a3945fdf8c1aeca11ab4ad1eea
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-tools/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireguard-tools/update.sh b/pkgs/by-name/wi/wireguard-tools/update.sh
index e549228e8f1f..ae1819a986e8 100755
--- a/pkgs/by-name/wi/wireguard-tools/update.sh
+++ b/pkgs/by-name/wi/wireguard-tools/update.sh
@@ -3,5 +3,5 @@
 
 set -eu -o pipefail
 
-version="$(curl -sL https://build.wireguard.com/distros.txt | sed -n 's/^upstream\tkmodtools\t\([^\t]\+\)\t.*/\1/p')"
+version="$(curl -sL https://build.wireguard.com/distros.txt | sed -n 's/^upstream\ttools\t\([^\t]\+\)\t.*/\1/p')"
 update-source-version wireguard-tools "$version"

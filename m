From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fladder: quote update script again
Date: Tue, 03 Mar 2026 11:36:07 +0000
Message-ID: <496184.patch.d5e6f86c1266@nixpkgs.nixlore.dev>
In-Reply-To: <496184@nixpkgs.nixlore.dev>
References: <496184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496184/commits/d5e6f86c1266a2043033de43cea847fa37202c1b
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fladder/update.sh b/pkgs/by-name/fl/fladder/update.sh
index e496a793a2d6..99db6d75c69e 100755
--- a/pkgs/by-name/fl/fladder/update.sh
+++ b/pkgs/by-name/fl/fladder/update.sh
@@ -3,7 +3,7 @@
 
 set -eou pipefail
 
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
 cd "$PACKAGE_DIR"
 while ! test -f flake.nix; do cd ..; done
 NIXPKGS_DIR="$PWD"

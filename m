From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perses: do not update to beta releases
Date: Sun, 03 Aug 2025 14:13:38 +0000
Message-ID: <430652.patch.8574495e9332@nixpkgs.nixlore.dev>
In-Reply-To: <430652@nixpkgs.nixlore.dev>
References: <430652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430652/commits/8574495e9332e374a143caf25c4e4e2361681248
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perses/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perses/update.sh b/pkgs/by-name/pe/perses/update.sh
index 092727655033..68e4ec1fc08b 100755
--- a/pkgs/by-name/pe/perses/update.sh
+++ b/pkgs/by-name/pe/perses/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-nix-update "${UPDATE_NIX_ATTR_PATH}" --version=unstable
+nix-update "${UPDATE_NIX_ATTR_PATH}"
 
 src="$(nix-build -A "${UPDATE_NIX_ATTR_PATH}".src --no-out-link)"
 

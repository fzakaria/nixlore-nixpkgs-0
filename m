From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wezterm: fix upstream owner in update.sh
Date: Sun, 28 Jun 2026 14:48:56 +0000
Message-ID: <536327.patch.0c231b456ee6@nixpkgs.nixlore.dev>
In-Reply-To: <536327@nixpkgs.nixlore.dev>
References: <536327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536327/commits/0c231b456ee62c82187ab43a2e2b3047f8421178
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wezterm/update.sh b/pkgs/by-name/we/wezterm/update.sh
index 25ee6b6050d2..d7b561697c12 100755
--- a/pkgs/by-name/we/wezterm/update.sh
+++ b/pkgs/by-name/we/wezterm/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-OWNER="wez"
+OWNER="wezterm"
 REPO="wezterm"
 
 NIXPKGS_ROOT=$(git rev-parse --show-toplevel)

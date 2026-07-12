From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/77] kiro: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:36 +0000
Message-ID: <541166.patch.26c7a71492cf@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/26c7a71492cf2470245a50e631a6be6cdf1b61dd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ki/kiro/update.sh b/pkgs/by-name/ki/kiro/update.sh
index 211dd624d020..07652514b9c2 100755
--- a/pkgs/by-name/ki/kiro/update.sh
+++ b/pkgs/by-name/ki/kiro/update.sh
@@ -12,7 +12,6 @@ SOURCES_JSON="${SCRIPT_DIR}/sources.json"
 # Platform configuration
 declare -A PLATFORM_URLS=(
     ["x86_64-linux"]="https://prod.download.desktop.kiro.dev/stable/metadata-linux-x64-stable.json"
-    ["x86_64-darwin"]="https://prod.download.desktop.kiro.dev/stable/metadata-dmg-darwin-x64-stable.json"
     ["aarch64-darwin"]="https://prod.download.desktop.kiro.dev/stable/metadata-dmg-darwin-arm64-stable.json"
 )
 

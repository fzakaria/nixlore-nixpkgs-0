From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/77] notesnook: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:14 +0000
Message-ID: <541166.patch.54e0a48d5376@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/54e0a48d5376622abe5aeb572bc65e462dfe5789
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/no/notesnook/update.sh b/pkgs/by-name/no/notesnook/update.sh
index ed977f182a0d..fcf8f5c6027e 100755
--- a/pkgs/by-name/no/notesnook/update.sh
+++ b/pkgs/by-name/no/notesnook/update.sh
@@ -18,7 +18,6 @@ fi
 for i in \
   "x86_64-linux linux_x86_64.AppImage" \
   "aarch64-linux linux_arm64.AppImage" \
-  "x86_64-darwin mac_x64.dmg" \
   "aarch64-darwin mac_arm64.dmg"; do
   set -- $i
   hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/streetwriters/notesnook/releases/download/v$latestVersion/notesnook_$2")")

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/77] dbeaver-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:37 +0000
Message-ID: <541166.patch.1f53ab6c98e2@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/1f53ab6c98e2144f330a18130666e8f474af516f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/update.sh b/pkgs/by-name/db/dbeaver-bin/update.sh
index 8ab7bd75fcef..8a1e992dcef1 100755
--- a/pkgs/by-name/db/dbeaver-bin/update.sh
+++ b/pkgs/by-name/db/dbeaver-bin/update.sh
@@ -18,7 +18,6 @@ fi
 for i in \
     "x86_64-linux linux-x86_64.tar.gz" \
     "aarch64-linux linux-aarch64.tar.gz" \
-    "x86_64-darwin macos-x86_64.dmg" \
     "aarch64-darwin macos-aarch64.dmg"
 do
     # shellcheck disable=SC2086 # $i is intentionally splitted to $1 and $2

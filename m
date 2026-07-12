From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/77] amp-cli: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:53 +0000
Message-ID: <541166.patch.f2e1368bb125@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/f2e1368bb125eddad2b41af832930208e227ab05
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/update.sh b/pkgs/by-name/am/amp-cli/update.sh
index 86b348d857a2..d795637ef432 100755
--- a/pkgs/by-name/am/amp-cli/update.sh
+++ b/pkgs/by-name/am/amp-cli/update.sh
@@ -10,7 +10,6 @@ cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
 for system in \
   x86_64-linux \
   aarch64-linux \
-  x86_64-darwin \
   aarch64-darwin
 do
   update-source-version amp-cli "$version" \

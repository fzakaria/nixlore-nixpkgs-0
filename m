From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/77] code-cursor: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:20 +0000
Message-ID: <541166.patch.6b29ad30d94a@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/6b29ad30d94a2e2e7021e56649b37a6d051ac583
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/update.sh b/pkgs/by-name/co/code-cursor/update.sh
index d0d7308c81e1..da907c7aa003 100755
--- a/pkgs/by-name/co/code-cursor/update.sh
+++ b/pkgs/by-name/co/code-cursor/update.sh
@@ -17,7 +17,6 @@ VSCODE=""
 for pair in \
   x86_64-linux:linux-x64 \
   aarch64-linux:linux-arm64 \
-  x86_64-darwin:darwin-x64 \
   aarch64-darwin:darwin-arm64
 do
   IFS=: read -r sys platform <<< "$pair"

From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/77] pgsql-tools: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:59:30 +0000
Message-ID: <541166.patch.6eacc88f2ad7@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/6eacc88f2ad70fa0954672e168112c4e2efc46fb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsql-tools/update.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgsql-tools/update.sh b/pkgs/by-name/pg/pgsql-tools/update.sh
index ddd35c318e8a..f6932338bd7f 100644
--- a/pkgs/by-name/pg/pgsql-tools/update.sh
+++ b/pkgs/by-name/pg/pgsql-tools/update.sh
@@ -19,7 +19,6 @@ update-source-version pgsql-tools "$latestVersion" --file=pkgs/by-name/pg/pgsql-
 declare -A platforms=(
   ["x86_64-linux"]="pgsqltoolsservice-linux-x64.tar.gz"
   ["aarch64-linux"]="pgsqltoolsservice-linux-arm64.tar.gz"
-  ["x86_64-darwin"]="pgsqltoolsservice-osx-x86.tar.gz"
   ["aarch64-darwin"]="pgsqltoolsservice-osx-arm64.tar.gz"
 )
 

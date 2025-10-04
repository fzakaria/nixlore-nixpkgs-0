From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] WIP: update.nix: use Unicode arrow
Date: Sat, 04 Oct 2025 22:28:45 +0000
Message-ID: <448659.patch.7414527f55c4@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/7414527f55c4d7e7411be4819e392060bc167a90
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
index ca35f04d1285..d4fec082680c 100644
--- a/maintainers/scripts/update.py
+++ b/maintainers/scripts/update.py
@@ -304,7 +304,7 @@ async def commit_changes(
         # Git can only handle a single index operation at a time
         async with merge_lock:
             await check_subprocess_output("git", "add", *change["files"], cwd=worktree)
-            commit_message = "{attrPath}: {oldVersion} -> {newVersion}".format(**change)
+            commit_message = "{attrPath}: {oldVersion} → {newVersion}".format(**change)
             if "commitMessage" in change:
                 commit_message = change["commitMessage"]
             elif "commitBody" in change:

From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: fix single plugin update message
Date: Fri, 30 Jan 2026 16:13:47 +0000
Message-ID: <485387.patch.69bb90d93c1f@nixpkgs.nixlore.dev>
In-Reply-To: <485387@nixpkgs.nixlore.dev>
References: <485387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485387/commits/69bb90d93c1facdaba490e05089dfd54aa790879
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow expected commit message.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/update.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/update.py b/pkgs/by-name/ya/yazi/plugins/update.py
index 59fcb48dd13d..3d7599b11290 100755
--- a/pkgs/by-name/ya/yazi/plugins/update.py
+++ b/pkgs/by-name/ya/yazi/plugins/update.py
@@ -376,7 +376,7 @@ def commit_changes(updated_plugins: list[dict[str, str]]) -> None:
 
         if len(updated_plugins) == 1:
             plugin = updated_plugins[0]
-            commit_message = f"yaziPlugins.{plugin['name']}: update from {plugin['old_version']} to {plugin['new_version']}"
+            commit_message = f"yaziPlugins.{plugin['name']}: {plugin['old_version']} -> {plugin['new_version']}"
             compare_url = get_compare_url(plugin)
             if compare_url:
                 commit_message += f"\n\nCompare: {compare_url}"

From: "Jonas" <1020064+jfietz@user.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.jump-to-char: Fix description
Date: Sun, 10 Aug 2025 09:10:52 +0000
Message-ID: <432468.patch.965003cab2fd@nixpkgs.nixlore.dev>
In-Reply-To: <432468@nixpkgs.nixlore.dev>
References: <432468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432468/commits/965003cab2fdbea8ad8aabd76ca0c3a9eae7da87
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description seems to have been incorrectly copy & pasted from
another plugin. The new description stems from the plugin's homepage: https://search.nixos.org/packages?channel=unstable&show=yaziPlugins.jump-to-char&from=0&size=50&sort=relevance&type=packages&query=jump
---
 pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix b/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
index 95fca5f6c711..8b4c7ba5e578 100644
--- a/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/jump-to-char/default.nix
@@ -15,7 +15,7 @@ mkYaziPlugin {
   };
 
   meta = {
-    description = "Switch the preview pane between hidden and shown";
+    description = "Vim-like f<char>, jump to the next file whose name starts with <char>.";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ khaneliman ];
   };

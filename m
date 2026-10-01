From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fishPlugins.bobthefish: add thegu5 to maintainers
Date: Thu, 01 Oct 2026 14:26:44 +0000
Message-ID: <569045.patch.72b345dcb128@nixpkgs.nixlore.dev>
In-Reply-To: <569045@nixpkgs.nixlore.dev>
References: <569045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569045/commits/72b345dcb128da44ef3b9265d49fc6841372693f
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/bobthefish.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
index 8a8ab3b05243..608037ffc62e 100644
--- a/pkgs/shells/fish/plugins/bobthefish.nix
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -18,6 +18,9 @@ buildFishPlugin {
     description = "Powerline-style, Git-aware fish theme optimized for awesome";
     homepage = "https://github.com/oh-my-fish/theme-bobthefish";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      thegu5
+    ];
   };
 }

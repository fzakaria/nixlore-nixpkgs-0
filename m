From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] budgie-gsettings-overrides: Temporarily enable builtin-theme
Date: Tue, 29 Sep 2026 12:41:17 +0000
Message-ID: <568241.patch.4e67c7d75543@nixpkgs.nixlore.dev>
In-Reply-To: <568241@nixpkgs.nixlore.dev>
References: <568241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568241/commits/4e67c7d7554308429ed6e62370f79bebb2c3eb41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be reverted when Qogir supports new Budgie menu.
---
 pkgs/by-name/bu/budgie-gsettings-overrides/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
index f45fc84c8341..146b88f4c44a 100644
--- a/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
+++ b/pkgs/by-name/bu/budgie-gsettings-overrides/package.nix
@@ -40,7 +40,8 @@ let
 
     [com.solus-project.budgie-panel:Budgie]
     dark-theme=false
-    builtin-theme=false
+    # See https://github.com/vinceliuice/Qogir-theme/issues/364.
+    builtin-theme=true
 
     [com.solus-project.icon-tasklist:Budgie]
     pinned-launchers=["nemo.desktop", "firefox.desktop", "vlc.desktop"]

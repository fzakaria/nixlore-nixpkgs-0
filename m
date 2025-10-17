From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] pomodoro-gtk: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:01 +0000
Message-ID: <452834.patch.6c7e24aa8a09@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/6c7e24aa8a0974c8f2dbd0c839ff15c588ab0632
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomodoro-gtk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pomodoro-gtk/package.nix b/pkgs/by-name/po/pomodoro-gtk/package.nix
index e31da5221375..9f0686ff4e6b 100644
--- a/pkgs/by-name/po/pomodoro-gtk/package.nix
+++ b/pkgs/by-name/po/pomodoro-gtk/package.nix
@@ -58,7 +58,10 @@ stdenv.mkDerivation {
     homepage = "https://gitlab.com/idevecore/pomodoro";
     license = lib.licenses.gpl3Plus;
     mainProgram = "pomodoro";
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      iedame
+    ];
     platforms = lib.platforms.unix;
   };
 }

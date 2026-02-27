From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vikunja: add adamcstephens to maintainers
Date: Fri, 27 Feb 2026 16:51:10 +0000
Message-ID: <494871.patch.f8aa9820f5a6@nixpkgs.nixlore.dev>
In-Reply-To: <494871@nixpkgs.nixlore.dev>
References: <494871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494871/commits/f8aa9820f5a6e2ed43d5533f79264342dd45c92e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a43370a4b794f8b6de35ab5b4c52c0c9ac35f65)
---
 pkgs/by-name/vi/vikunja/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 79b1147efd7d..8e7cc72d52aa 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -142,7 +142,10 @@ buildGoModule {
     description = "Todo-app to organize your life";
     homepage = "https://vikunja.io/";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ leona ];
+    maintainers = with lib.maintainers; [
+      leona
+      adamcstephens
+    ];
     mainProgram = "vikunja";
     platforms = lib.platforms.linux;
   };

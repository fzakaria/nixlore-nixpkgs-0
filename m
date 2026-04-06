From: "Zach Thieme" <zach@techsage.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers: add zachthieme
Date: Mon, 06 Apr 2026 03:30:28 +0000
Message-ID: <507161.patch.3058087dad02@nixpkgs.nixlore.dev>
In-Reply-To: <507161@nixpkgs.nixlore.dev>
References: <507161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507161/commits/3058087dad0273e11bea4d6146f53add624e39d6
X-GitHub-Login: zachthieme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add zachthieme as maintainer for grove, tick, pike-md, and wen.
---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/gr/grove/package.nix   | 2 +-
 pkgs/by-name/pi/pike-md/package.nix | 2 +-
 pkgs/by-name/ti/tick/package.nix    | 2 +-
 pkgs/by-name/we/wen/package.nix     | 2 +-
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f33011282c60..4ef139feb1cb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30099,6 +30099,12 @@
     githubId = 908716;
     name = "Zach Coyle";
   };
+  zachthieme = {
+    email = "zach@techsage.org";
+    github = "zachthieme";
+    githubId = 590418;
+    name = "Zach Thieme";
+  };
   ZachDavies = {
     name = "Zach Davies";
     email = "zdmalta@proton.me";
diff --git a/pkgs/by-name/gr/grove/package.nix b/pkgs/by-name/gr/grove/package.nix
index 2416ee1c4654..21469d6b8cc6 100644
--- a/pkgs/by-name/gr/grove/package.nix
+++ b/pkgs/by-name/gr/grove/package.nix
@@ -50,7 +50,7 @@ buildGoModule {
     description = "Interactive web-based org chart planner with CSV/XLSX import and drag-and-drop editing";
     homepage = "https://github.com/zachthieme/grove";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ zachthieme ];
     mainProgram = "grove";
   };
 }
diff --git a/pkgs/by-name/pi/pike-md/package.nix b/pkgs/by-name/pi/pike-md/package.nix
index d6f6b6a99c6b..02fc5c46c2dd 100644
--- a/pkgs/by-name/pi/pike-md/package.nix
+++ b/pkgs/by-name/pi/pike-md/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     description = "Task extraction tool that scans markdown files for checkboxes and tagged items";
     homepage = "https://github.com/zachthieme/pike";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ zachthieme ];
     mainProgram = "pike-md";
   };
 })
diff --git a/pkgs/by-name/ti/tick/package.nix b/pkgs/by-name/ti/tick/package.nix
index d553bbc529b5..b4effd5b799d 100644
--- a/pkgs/by-name/ti/tick/package.nix
+++ b/pkgs/by-name/ti/tick/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Terminal dashboard showing nightly host upgrade quota to hit a deadline";
     homepage = "https://github.com/zachthieme/tick";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ zachthieme ];
     mainProgram = "tick";
   };
 })
diff --git a/pkgs/by-name/we/wen/package.nix b/pkgs/by-name/we/wen/package.nix
index c2f04ba925c3..d6fba0a87cf6 100644
--- a/pkgs/by-name/we/wen/package.nix
+++ b/pkgs/by-name/we/wen/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     description = "Natural language date parser and interactive terminal calendar";
     homepage = "https://github.com/zachthieme/wen";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ zachthieme ];
     mainProgram = "wen";
   };
 })

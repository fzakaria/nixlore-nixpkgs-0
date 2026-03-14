From: "santoshxshrestha" <santoshxshrestha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: santosh -> vimlinuz
Date: Sat, 14 Mar 2026 12:43:43 +0000
Message-ID: <499817.patch.d90ddb9d40d2@nixpkgs.nixlore.dev>
In-Reply-To: <499817@nixpkgs.nixlore.dev>
References: <499817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499817/commits/d90ddb9d40d2d58c5daa9785b07a9322b895e351
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 12 ++++++------
 pkgs/by-name/ni/nightdiamond-cursors/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb37e0498980..f96365d70668 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23927,12 +23927,6 @@
     email = "hey@sandydoo.me";
     matrix = "@sandydoo:matrix.org";
   };
-  santosh = {
-    email = "santoshxshrestha@gmail.com";
-    name = "Santosh Shrestha";
-    github = "santoshxshrestha";
-    githubId = 182977126;
-  };
   sarahec = {
     email = "seclark@nextquestion.net";
     github = "sarahec";
@@ -28402,6 +28396,12 @@
     githubId = 7235381;
     name = "Ondřej Kvapil";
   };
+  vimlinuz = {
+    email = "vimlinuz@gmail.com";
+    name = "Santosh Shrestha";
+    github = "vimlinuz";
+    githubId = 182977126;
+  };
   vincentbernat = {
     email = "vincent@bernat.ch";
     github = "vincentbernat";
diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
index c7e0c8c409e1..708d0077b5be 100644
--- a/pkgs/by-name/ni/nightdiamond-cursors/package.nix
+++ b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
@@ -27,6 +27,6 @@ stdenvNoCC.mkDerivation {
     description = "NightDiamond cursor themes";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ santosh ];
+    maintainers = with lib.maintainers; [ vimlinuz ];
   };
 }

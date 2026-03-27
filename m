From: "nitinbhat972" <nitinbhat972@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cwal: format with treefmt
Date: Fri, 27 Mar 2026 13:19:50 +0000
Message-ID: <504099.patch.7721ba6a35cf@nixpkgs.nixlore.dev>
In-Reply-To: <504099@nixpkgs.nixlore.dev>
References: <504099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504099/commits/7721ba6a35cf33ba19dd624bd01223d285a579ab
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 12 ++++++------
 pkgs/by-name/cw/cwal/package.nix |  5 ++++-
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d1263fd20c46..2fc5a8884fb5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19300,12 +19300,6 @@
     githubId = 368712;
     name = "Niels Egberts";
   };
-  nitinbhat972 = {
-    email = "nitinbhat972@gmail.com";
-    github = "nitinbhat972";
-    githubId = 80189191;
-    name = "Nitin Bhat";
-  };
   nigelgbanks = {
     name = "Nigel Banks";
     email = "nigel.g.banks@gmail.com";
@@ -19454,6 +19448,12 @@
     github = "Nishimara";
     githubId = 59232119;
   };
+  nitinbhat972 = {
+    email = "nitinbhat972@gmail.com";
+    github = "nitinbhat972";
+    githubId = 80189191;
+    name = "Nitin Bhat";
+  };
   nitsky = {
     name = "nitsky";
     github = "nitsky";
diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index 12a134217268..45bb0b1387f0 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     mainProgram = "cwal";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ gustlik501 nitinbhat972];
+    maintainers = with lib.maintainers; [
+      gustlik501
+      nitinbhat972
+    ];
   };
 })

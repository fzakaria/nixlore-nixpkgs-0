From: "Davy" <me@davy.tw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: update github username davy-tw
Date: Thu, 08 Oct 2026 14:08:57 +0000
Message-ID: <571739.patch.0cdd0132ebff@nixpkgs.nixlore.dev>
In-Reply-To: <571739@nixpkgs.nixlore.dev>
References: <571739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571739/commits/0cdd0132ebffa5191bdd0b3e36c91d033512b647
X-GitHub-Login: davy-tw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 12 ++++++------
 pkgs/development/compilers/crystal/default.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ecd5f8289fb..7096c1914600 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6628,12 +6628,6 @@
     githubId = 11035569;
     name = "David Sawatzke";
   };
-  david50407 = {
-    email = "me@davy.tw";
-    github = "david50407";
-    githubId = 841969;
-    name = "David Kuo";
-  };
   davidak = {
     email = "post@davidak.de";
     matrix = "@davidak:matrix.org";
@@ -6702,6 +6696,12 @@
     githubId = 11422515;
     name = "David Sánchez";
   };
+  davy-tw = {
+    email = "me@davy.tw";
+    github = "davy-tw";
+    githubId = 841969;
+    name = "Tzu-Te \"Davy\" Kuo";
+  };
   dawidd6 = {
     email = "dawidd0811@gmail.com";
     github = "dawidd6";
diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 3c6d6f85fe69..407b7e85ee88 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -275,7 +275,7 @@ let
         homepage = "https://crystal-lang.org/";
         license = lib.licenses.asl20;
         maintainers = with lib.maintainers; [
-          david50407
+          davy-tw
           peterhoeg
           donovanglover
         ];

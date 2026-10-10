From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: prefix numeric handle with underscore
Date: Sat, 10 Oct 2026 17:33:26 +0000
Message-ID: <572556.patch.fb7bbe04a793@nixpkgs.nixlore.dev>
In-Reply-To: <572556@nixpkgs.nixlore.dev>
References: <572556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572556/commits/fb7bbe04a793ec9b7178d7d4ff6452b454d86061
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 12 ++++++------
 pkgs/by-name/sp/spec-kit/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4f48e5c3d72..279204c69f37 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -63,12 +63,6 @@
 {
   # keep-sorted start case=no numeric=no block=yes
 
-  "3mp3ri0r" = {
-    email = "christoforus@xendit.co";
-    github = "3mp3ri0r";
-    githubId = 3140815;
-    name = "Christoforus Surjoputro";
-  };
   _0b11stan = {
     name = "Tristan Auvinet Pinaudeau";
     email = "tristan@tic.sh";
@@ -267,6 +261,12 @@
     github = "3JlOy-PYCCKUi";
     githubId = 46464602;
   };
+  _3mp3ri0r = {
+    email = "christoforus@xendit.co";
+    github = "3mp3ri0r";
+    githubId = 3140815;
+    name = "Christoforus Surjoputro";
+  };
   _3noch = {
     email = "eacameron@gmail.com";
     github = "3noch";
diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
index 28d90f3e9a54..8afec0b6504d 100644
--- a/pkgs/by-name/sp/spec-kit/package.nix
+++ b/pkgs/by-name/sp/spec-kit/package.nix
@@ -47,7 +47,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [
       lib.maintainers.luochen1990
-      lib.maintainers."3mp3ri0r"
+      lib.maintainers._3mp3ri0r
     ];
     mainProgram = "specify";
   };

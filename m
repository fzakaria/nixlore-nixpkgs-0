From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop CrazedProgrammer
Date: Tue, 07 Oct 2025 22:07:51 +0000
Message-ID: <449678.patch.acddbec318a5@nixpkgs.nixlore.dev>
In-Reply-To: <449678@nixpkgs.nixlore.dev>
References: <449678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449678/commits/acddbec318a5fe0e4eec79e74c90c67daa12b3b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/cc/ccemux/package.nix   | 1 -
 pkgs/by-name/co/compsize/package.nix | 2 +-
 pkgs/by-name/cu/curlpp/package.nix   | 2 +-
 pkgs/by-name/ur/urn/package.nix      | 2 +-
 5 files changed, 3 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e0eb9d8ca1ee..ff888b069ee8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5308,12 +5308,6 @@
     githubId = 1957293;
     name = "Casey Ransom";
   };
-  CrazedProgrammer = {
-    email = "crazedprogrammer@gmail.com";
-    github = "CrazedProgrammer";
-    githubId = 12202789;
-    name = "CrazedProgrammer";
-  };
   creator54 = {
     email = "hi.creator54@gmail.com";
     github = "Creator54";
diff --git a/pkgs/by-name/cc/ccemux/package.nix b/pkgs/by-name/cc/ccemux/package.nix
index b0efaa8b42bb..b6ba73ad22ff 100644
--- a/pkgs/by-name/cc/ccemux/package.nix
+++ b/pkgs/by-name/cc/ccemux/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.mit;
     maintainers = with maintainers; [
-      CrazedProgrammer
       viluon
     ];
     mainProgram = "ccemux";
diff --git a/pkgs/by-name/co/compsize/package.nix b/pkgs/by-name/co/compsize/package.nix
index 519b4f9f4b91..13534de903f1 100644
--- a/pkgs/by-name/co/compsize/package.nix
+++ b/pkgs/by-name/co/compsize/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     mainProgram = "compsize";
     homepage = "https://github.com/kilobyte/compsize";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ CrazedProgrammer ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/cu/curlpp/package.nix b/pkgs/by-name/cu/curlpp/package.nix
index eb2c8f8f95e6..27dd36fc091b 100644
--- a/pkgs/by-name/cu/curlpp/package.nix
+++ b/pkgs/by-name/cu/curlpp/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     description = "C++ wrapper around libcURL";
     mainProgram = "curlpp-config";
     license = licenses.mit;
-    maintainers = with maintainers; [ CrazedProgrammer ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ur/urn/package.nix b/pkgs/by-name/ur/urn/package.nix
index 9f1ee36f59a6..409de4471f2e 100644
--- a/pkgs/by-name/ur/urn/package.nix
+++ b/pkgs/by-name/ur/urn/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     description = "Yet another Lisp variant which compiles to Lua";
     mainProgram = "urn";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ CrazedProgrammer ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 

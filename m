From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] foomatic-db*: enable `strictDeps`
Date: Fri, 14 Aug 2026 13:41:03 +0000
Message-ID: <552653.patch.e89a7df1ad6b@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/e89a7df1ad6bd16b319b5f2bdee82d8efa276bbc
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foomatic-db-engine/package.nix  | 2 ++
 pkgs/by-name/fo/foomatic-db-nonfree/package.nix | 2 ++
 pkgs/by-name/fo/foomatic-db-ppds/package.nix    | 2 ++
 pkgs/by-name/fo/foomatic-db/package.nix         | 2 ++
 4 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index f2868e5431a1..4663c1da64fa 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -31,6 +31,8 @@ perlPackages.buildPerlPackage rec {
 
   outputs = [ "out" ];
 
+  strictDeps = true;
+
   propagatedBuildInputs = [
     perlPackages.Clone
     perlPackages.DBI
diff --git a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
index 6d52b503b501..7a361e2bfa58 100644
--- a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cRZH0CXg03FEqUJdxaNnPVXjf8+ct86PjhL59WQbw60=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoconf
     automake
diff --git a/pkgs/by-name/fo/foomatic-db-ppds/package.nix b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
index 6426c0e949b9..732344514cae 100644
--- a/pkgs/by-name/fo/foomatic-db-ppds/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation {
     lib.lists.head
   ];
 
+  strictDeps = true;
+
   buildInputs = [
     coreutils
     cups-filters
diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index e8b1f10cdb60..3b7adca841f5 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mQEOV+NJId5h/hYOL+2JrEHjqM77qRExDNeqZ0IyA08=";
   };
 
+  strictDeps = true;
+
   buildInputs = [
     coreutils
     cups

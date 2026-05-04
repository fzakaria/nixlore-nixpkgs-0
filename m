From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove antoinerg
Date: Mon, 04 May 2026 12:03:06 +0000
Message-ID: <516479.patch.207e52917365@nixpkgs.nixlore.dev>
In-Reply-To: <516479@nixpkgs.nixlore.dev>
References: <516479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516479/commits/207e52917365ee7e534e9521749885493cbddf9d
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 .../python-modules/dash-core-components/default.nix         | 2 +-
 .../python-modules/dash-html-components/default.nix         | 2 +-
 pkgs/development/python-modules/dash-table/default.nix      | 2 +-
 pkgs/development/python-modules/dash/default.nix            | 5 +----
 5 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b771a590c9dd..7c670c689151 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1955,12 +1955,6 @@
     githubId = 14838767;
     name = "Jacopo Scannella";
   };
-  antoinerg = {
-    email = "roygobeil.antoine@gmail.com";
-    github = "antoinerg";
-    githubId = 301546;
-    name = "Antoine Roy-Gobeil";
-  };
   anton-4 = {
     name = "Anton";
     github = "Anton-4";
diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
index 3af654843852..47d593f502c2 100644
--- a/pkgs/development/python-modules/dash-core-components/default.nix
+++ b/pkgs/development/python-modules/dash-core-components/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage (finalAttrs: {
     description = "Dash component starter pack";
     homepage = "https://dash.plot.ly/dash-core-components";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.antoinerg ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/dash-html-components/default.nix b/pkgs/development/python-modules/dash-html-components/default.nix
index fd40f403f780..91e4ec8d9463 100644
--- a/pkgs/development/python-modules/dash-html-components/default.nix
+++ b/pkgs/development/python-modules/dash-html-components/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "HTML components for Dash";
     homepage = "https://dash.plot.ly/dash-html-components";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.antoinerg ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dash-table/default.nix b/pkgs/development/python-modules/dash-table/default.nix
index f17ac4af5ce0..0894433a6c59 100644
--- a/pkgs/development/python-modules/dash-table/default.nix
+++ b/pkgs/development/python-modules/dash-table/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "First-Class Interactive DataTable for Dash";
     homepage = "https://dash.plot.ly/datatable";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.antoinerg ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index b7a9230937a9..e7dadfb8cb11 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -138,9 +138,6 @@ buildPythonPackage (finalAttrs: {
     description = "Python framework for building analytical web applications";
     homepage = "https://dash.plot.ly/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      antoinerg
-      tomasajt
-    ];
+    maintainers = with lib.maintainers; [ tomasajt ];
   };
 })

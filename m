From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: drop gbpdt
Date: Tue, 06 Jan 2026 14:57:06 +0000
Message-ID: <477460.patch.a2c9030e31fc@nixpkgs.nixlore.dev>
In-Reply-To: <477460@nixpkgs.nixlore.dev>
References: <477460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477460/commits/a2c9030e31fca68e2b3112f2a0defd6a8c8149bd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023/2024, does not react to maintainer pings.
---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/ap/apache-airflow/python-package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e656a6687ed4..12bf2e4f5b49 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9351,12 +9351,6 @@
     githubId = 16470252;
     name = "Gemini Lasswell";
   };
-  gbpdt = {
-    email = "nix@pdtpartners.com";
-    github = "gbpdt";
-    githubId = 25106405;
-    name = "Graham Bennett";
-  };
   gbtb = {
     email = "goodbetterthebeast3@gmail.com";
     github = "gbtb";
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index e315c6ed3c91..bf4281e0baad 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -346,7 +346,6 @@ buildPythonPackage rec {
     changelog = "https://airflow.apache.org/docs/apache-airflow/${version}/release_notes.html";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      gbpdt
       taranarmo
     ];
   };

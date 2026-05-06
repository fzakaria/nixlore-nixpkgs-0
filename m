From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/38] apache-airflow: migrate from fetcherVersion = 1 to fetcherVersion = 3
Date: Wed, 06 May 2026 22:22:53 +0000
Message-ID: <517462.patch.c31f5094cde6@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/c31f5094cde6da976a8c184ebee0ab1cec6e93ad
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index ac522c31857b..7f47246fddcd 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -111,8 +111,8 @@ let
     pnpmDeps = fetchPnpmDeps {
       pname = "airflow-ui";
       inherit sourceRoot src version;
-      fetcherVersion = 1;
-      hash = "sha256-UcEFQkDZ9Ye+VfyJ9rdZKe0wilTgO4dMsULABWfL2Co=";
+      fetcherVersion = 3;
+      hash = "sha256-jpv47+DAAoMB4pJBcv5G6zTGQ+/qdg86iQ/H22gwpro=";
     };
 
     buildPhase = ''
@@ -140,8 +140,8 @@ let
     pnpmDeps = fetchPnpmDeps {
       pname = "simple-auth-manager-ui";
       inherit sourceRoot src version;
-      fetcherVersion = 1;
-      hash = "sha256-8nZdWnhERUkiaY8USyy/a/j+dMksjmEzCabSkysndSE=";
+      fetcherVersion = 3;
+      hash = "sha256-ccLGYaAYJWSgegO+IfVZv1WdZ5YjhYYTZivqtDjdoOk=";
     };
 
     buildPhase = ''

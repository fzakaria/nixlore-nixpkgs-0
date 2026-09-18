From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/52] apache-airflow: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:07 +0000
Message-ID: <564645.patch.5fd216f13af1@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/5fd216f13af1bf62ae4ef7d93c3d0ffc607a0169
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 514d76940a84..cf08710d9401 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -363,7 +363,6 @@ buildPythonPackage (
     pname = "apache-airflow";
     version = "3.3.1";
 
-    strictDeps = true;
     __structuredAttrs = true;
 
     src = fetchFromGitHub {

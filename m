From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] apache-airflow: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:25 +0000
Message-ID: <571869.patch.cbe10e95dd1c@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/cbe10e95dd1cce4e9e324499936dcab0d7eb972d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-airflow/python-package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index e5e5dc846bba..5079882c4b93 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -397,8 +397,6 @@ buildPythonPackage (
     pname = "apache-airflow";
     version = "3.3.2";
 
-    __structuredAttrs = true;
-
     src = fetchFromGitHub {
       owner = "apache";
       repo = "airflow";

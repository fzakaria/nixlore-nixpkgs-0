From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-import-export: 4.4.5 -> 4.4.6
Date: Sat, 28 Nov 2026 23:41:33 +0000
Message-ID: <594788.patch.3aa069a49491@nixpkgs.nixlore.dev>
In-Reply-To: <594788@nixpkgs.nixlore.dev>
References: <594788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594788/commits/3aa069a494917aef2c6b8cfa0825c00b4eb68ac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-import-export/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index d21df45aa1b7..9c26fd0b0252 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "4.4.5";
+  version = "4.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-import-export";
     repo = "django-import-export";
     tag = version;
-    hash = "sha256-8BuKnHCosvuzSZjqiLPnQ1Ff3bzSxD6xUL7Q7IfG30g=";
+    hash = "sha256-tQZxeDbZ3lphK2V619Nl1c8QUYB5m80HNf+0j9JQIVc=";
   };
 
   pythonRelaxDeps = [ "tablib" ];

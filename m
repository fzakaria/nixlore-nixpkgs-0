From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-import-export: 4.4.4 -> 4.4.5
Date: Tue, 17 Nov 2026 08:19:56 +0000
Message-ID: <589386.patch.9ea437931b12@nixpkgs.nixlore.dev>
In-Reply-To: <589386@nixpkgs.nixlore.dev>
References: <589386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589386/commits/9ea437931b12affad5bec63a0faf8a48e97671c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-import-export/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index a5bb6cfea8dc..d21df45aa1b7 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "django-import-export";
-  version = "4.4.4";
+  version = "4.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-import-export";
     repo = "django-import-export";
     tag = version;
-    hash = "sha256-Mp81Wrrlnzx0cP6CNazsoP776/RF1qxSlpDc0eDL+Mc=";
+    hash = "sha256-8BuKnHCosvuzSZjqiLPnQ1Ff3bzSxD6xUL7Q7IfG30g=";
   };
 
   pythonRelaxDeps = [ "tablib" ];

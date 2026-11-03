From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-tree-queries: 0.27 -> 0.28
Date: Tue, 03 Nov 2026 18:16:30 +0000
Message-ID: <582774.patch.60c41d669c5a@nixpkgs.nixlore.dev>
In-Reply-To: <582774@nixpkgs.nixlore.dev>
References: <582774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582774/commits/60c41d669c5a8c766d4ab406365a96f8c9836ccb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-tree-queries/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-tree-queries/default.nix b/pkgs/development/python-modules/django-tree-queries/default.nix
index 4bbf0b9a08e9..f6d1c5af9f85 100644
--- a/pkgs/development/python-modules/django-tree-queries/default.nix
+++ b/pkgs/development/python-modules/django-tree-queries/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "django-tree-queries";
-  version = "0.27";
+  version = "0.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "feincms";
     repo = "django-tree-queries";
     tag = version;
-    hash = "sha256-GyQFVwlG7P4fxD4QYtW9mHEwwhdv4i2lgp26XVDMa3g=";
+    hash = "sha256-j8YPljgXsf5Oq1iL/KDn+F7RVkUcOrqF8Y+oIM8Tivo=";
   };
 
   build-system = [

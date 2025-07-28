From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-markup: 1.9.1 -> 1.10
Date: Mon, 28 Jul 2025 02:42:58 +0000
Message-ID: <428973.patch.90948497a0d7@nixpkgs.nixlore.dev>
In-Reply-To: <428973@nixpkgs.nixlore.dev>
References: <428973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428973/commits/90948497a0d7bf9e0e69610643818d527f727989
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-markup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-markup/default.nix b/pkgs/development/python-modules/django-markup/default.nix
index af4ba2fec816..237ac8546a21 100644
--- a/pkgs/development/python-modules/django-markup/default.nix
+++ b/pkgs/development/python-modules/django-markup/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "django-markup";
-  version = "1.9.1";
+  version = "1.10";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "bartTC";
     repo = "django-markup";
     tag = "v${version}";
-    hash = "sha256-dj5Z36W4Stly203SKWpR/DF+Wf7+ejbZnDCmHNRb3c0=";
+    hash = "sha256-LcEbN5/LbY3xWellBVK2Kfvt/XLzRJjGWcEk8h722Og=";
   };
 
   build-system = [ poetry-core ];
@@ -76,7 +76,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Generic Django application to convert text with specific markup to html";
     homepage = "https://github.com/bartTC/django-markup";
-    changelog = "https://github.com/bartTC/django-markup/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/bartTC/django-markup/blob/${src.tag}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
   };

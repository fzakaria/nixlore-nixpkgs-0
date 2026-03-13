From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-markdownify: 0.9.5 -> 0.9.6
Date: Fri, 13 Mar 2026 00:58:40 +0000
Message-ID: <499426.patch.7e3ea44f86e2@nixpkgs.nixlore.dev>
In-Reply-To: <499426@nixpkgs.nixlore.dev>
References: <499426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499426/commits/7e3ea44f86e2fd262ee775da29cff3ea0193da7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-markdownify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-markdownify/default.nix b/pkgs/development/python-modules/django-markdownify/default.nix
index 65846fc6a3a6..5adb99e29c1f 100644
--- a/pkgs/development/python-modules/django-markdownify/default.nix
+++ b/pkgs/development/python-modules/django-markdownify/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "django-markdownify";
-  version = "0.9.5";
+  version = "0.9.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwinmatijsen";
     repo = "django-markdownify";
     tag = version;
-    hash = "sha256-KYU8p8NRD4EIS/KhOk9nvmXCf0RWEc+IFZ57YtsDSWE=";
+    hash = "sha256-L/N0jjxBz7aQletOg+qairgq4utifPz4oqjT9AcljLI=";
   };
 
   dependencies = [

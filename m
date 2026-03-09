From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cms: 5.0.6 -> 4.1.10
Date: Mon, 09 Mar 2026 11:48:54 +0000
Message-ID: <498197.patch.736cf1a6bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <498197@nixpkgs.nixlore.dev>
References: <498197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498197/commits/736cf1a6bdb736828d67ec8325c98b4916d38576
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-cms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
index 6c1adec9ab8b..23e78d706605 100644
--- a/pkgs/development/python-modules/django-cms/default.nix
+++ b/pkgs/development/python-modules/django-cms/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "django-cms";
-  version = "5.0.6";
+  version = "4.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-cms";
     repo = "django-cms";
     tag = version;
-    hash = "sha256-pYxIW/GGBIKzsQs2QJiRkScDPzSf3YXC+HkDsfAgg/w=";
+    hash = "sha256-Bs7VqqUuwirPRafYHXaRWfyTaX1uSomvWy8RTH37qjw=";
   };
 
   build-system = [ setuptools ];

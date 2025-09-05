From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-i18nfield: 1.10.2 -> 1.11.0
Date: Fri, 05 Sep 2025 08:56:54 +0000
Message-ID: <440363.patch.76441825d279@nixpkgs.nixlore.dev>
In-Reply-To: <440363@nixpkgs.nixlore.dev>
References: <440363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440363/commits/76441825d2792976121ce71ac2fbdc0b59dda619
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raphaelm/django-i18nfield/compare/1.10.2...1.11.0
---
 pkgs/development/python-modules/django-i18nfield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-i18nfield/default.nix b/pkgs/development/python-modules/django-i18nfield/default.nix
index 06b89d1101cf..f6120fdfa871 100644
--- a/pkgs/development/python-modules/django-i18nfield/default.nix
+++ b/pkgs/development/python-modules/django-i18nfield/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "django-i18nfield";
-  version = "1.10.2";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-i18nfield";
     tag = version;
-    hash = "sha256-27PR2jLDXxRSgbJvRxDSBK4sTiqGAhP+XYg/fCg9AzM=";
+    hash = "sha256-0r4ICS8E0OFMrR7IoyiFyXBvAkQjSBb0HtEcb31f4Rw=";
   };
 
   build-system = [ setuptools ];

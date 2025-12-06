From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pgactivity: 1.7.1 -> 1.8.0
Date: Sat, 06 Dec 2025 11:48:26 +0000
Message-ID: <468387.patch.ad6f7e67257e@nixpkgs.nixlore.dev>
In-Reply-To: <468387@nixpkgs.nixlore.dev>
References: <468387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468387/commits/ad6f7e67257ea55676ac67f5d6f5340dd1784c42
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-pgactivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-pgactivity/default.nix b/pkgs/development/python-modules/django-pgactivity/default.nix
index db2044f9b565..facd4fca9050 100644
--- a/pkgs/development/python-modules/django-pgactivity/default.nix
+++ b/pkgs/development/python-modules/django-pgactivity/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-pgactivity";
-  version = "1.7.1";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AmbitionEng";
     repo = "django-pgactivity";
     tag = version;
-    hash = "sha256-PDJJf0PI5aqFn1HODv6wRSgTCr9ajfpPSDCB8twrFcQ=";
+    hash = "sha256-e+PodpFsGxx4SE6zQD2qVDAXx44xeIdsBO7YsdbSjiU=";
   };
 
   build-system = [ poetry-core ];

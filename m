From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-json-widget: 2.1.1 -> 2.2.0
Date: Thu, 19 Nov 2026 21:19:05 +0000
Message-ID: <590609.patch.ff2b1a93f134@nixpkgs.nixlore.dev>
In-Reply-To: <590609@nixpkgs.nixlore.dev>
References: <590609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590609/commits/ff2b1a93f1342a3e1135a89d1ba2f4448aeba2e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-json-widget/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
index e89c6249b523..eaf93e7fed1b 100644
--- a/pkgs/development/python-modules/django-json-widget/default.nix
+++ b/pkgs/development/python-modules/django-json-widget/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "django-json-widget";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmrivas86";
     repo = "django-json-widget";
     tag = "v${version}";
-    hash = "sha256-AABJHWoEIcyJyRHv3sp1d1l6ZByF8Q5h+xEHJe/4uC0=";
+    hash = "sha256-MStS5lUeaTcYr+G21zmuFxi/2Oi9qDR5gF6YjO+qB1M=";
   };
 
   build-system = [

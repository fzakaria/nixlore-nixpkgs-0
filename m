From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.django-rq: 3.1 -> 3.2.1
Date: Mon, 08 Dec 2025 00:11:53 +0000
Message-ID: <468833.patch.f84be4d7b80e@nixpkgs.nixlore.dev>
In-Reply-To: <468833@nixpkgs.nixlore.dev>
References: <468833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468833/commits/f84be4d7b80e8dfefe1bd5d2579c529e7733b83b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rq/django-rq/releases/tag/v3.2
https://github.com/rq/django-rq/releases/tag/v3.2.1
---
 pkgs/development/python-modules/django-rq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-rq/default.nix b/pkgs/development/python-modules/django-rq/default.nix
index 1cbd4d7c3011..e2cde4193c0c 100644
--- a/pkgs/development/python-modules/django-rq/default.nix
+++ b/pkgs/development/python-modules/django-rq/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "django-rq";
-  version = "3.1";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rq";
     repo = "django-rq";
     tag = "v${version}";
-    hash = "sha256-TnOKgw52ykKcR0gHXcdYfv77js7I63PE1F3POdwJgvc=";
+    hash = "sha256-oHBQpGRiNJFt07KEPC+KcCF6qM5PgSTyr0t35iyYhK4=";
   };
 
   build-system = [ hatchling ];

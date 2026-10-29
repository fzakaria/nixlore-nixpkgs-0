From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.django_5: 5.2.18 -> 5.2.19
Date: Thu, 29 Oct 2026 06:10:31 +0000
Message-ID: <580394.patch.39b3e4ef5816@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/39b3e4ef581647d7e8430c6fdb457f4b1f742642
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/5.2/releases/5.2.19/
https://www.djangoproject.com/weblog/2026/nov/03/security-releases/

Fixes:
CVE-2026-108147, CVE-2026-111211, CVE-2026-111362, CVE-2026-113593,
CVE-2026-113733, CVE-2026-114582
---
 pkgs/development/python-modules/django/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index 12424533b970..a47d599782a4 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "5.2.18";
+  version = "5.2.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-XoNmtE4gmpm/i9vfaQwHZw1q6ctxSvotu0I+02UZutk=";
+    hash = "sha256-XnSmncUWLnWLGRCvWC1AsBfNJnxg2dLnv5asLGXV3c0=";
   };
 
   patches = [

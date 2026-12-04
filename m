From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.django: 5.2.19 -> 5.2.20
Date: Fri, 04 Dec 2026 12:34:58 +0000
Message-ID: <597482.patch.24313405ce4f@nixpkgs.nixlore.dev>
In-Reply-To: <597482@nixpkgs.nixlore.dev>
References: <597482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597482/commits/24313405ce4f4178dfb296787e854d79dd003c22
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.djangoproject.com/en/5.2/releases/5.2.20/
https://www.djangoproject.com/weblog/2026/dec/02/security-releases/

Fixes:
CVE-2026-115868, CVE-2026-125673, CVE-2026-119642, CVE-2026-127929,
CVE-2026-132809, CVE-2026-132092

(cherry picked from commit 1508f7feffc07b80ee503812dba92b6ea76e69dd)
---
 pkgs/development/python-modules/django/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index bd4e459df862..52a95aa11a26 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "5.2.19";
+  version = "5.2.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-XnSmncUWLnWLGRCvWC1AsBfNJnxg2dLnv5asLGXV3c0=";
+    hash = "sha256-NRkroj/OrCG9e3hysvdLkw+CPyeF74/cWtxxgE7lbmY=";
   };
 
   patches = [

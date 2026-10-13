From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-filter: 26.1 -> 26.2
Date: Tue, 13 Oct 2026 04:27:45 +0000
Message-ID: <573485.patch.a0ad94717483@nixpkgs.nixlore.dev>
In-Reply-To: <573485@nixpkgs.nixlore.dev>
References: <573485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573485/commits/a0ad947174831afb181f35902caf1acfda69d3e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-filter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
index c75a0002571a..ceff8f118502 100644
--- a/pkgs/development/python-modules/django-filter/default.nix
+++ b/pkgs/development/python-modules/django-filter/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-filter";
-  version = "26.1";
+  version = "26.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "carltongibson";
     repo = "django-filter";
     tag = finalAttrs.version;
-    hash = "sha256-Sls/imzl2dzUfVcJTUqpCQTDRH9H09uxx27TnU0R0WI=";
+    hash = "sha256-gEYt4FoWoUt3itaP7N7fG335RoWAk2yS/PCRg+d+Keo=";
   };
 
   build-system = [ flit-core ];

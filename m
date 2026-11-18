From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.weblate-schemas: 2026.8 -> 2026.14
Date: Wed, 18 Nov 2026 14:43:33 +0000
Message-ID: <589941.patch.4b98113dfefe@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/4b98113dfefe0c0ba6387c9aeb3736dd1c8b83ce
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/weblate_schemas/compare/2026.8...2026.14

Changelog: https://github.com/WeblateOrg/weblate_schemas/blob/2026.14/CHANGES.rst
---
 pkgs/development/python-modules/weblate-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index b0bf93278078..f474355d6b5c 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weblate-schemas";
-  version = "2026.8";
+  version = "2026.14";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate_schemas";
     tag = finalAttrs.version;
-    hash = "sha256-0RiRD5CGzVSDE+83VYpZBQ4L6axmRrhnNQvQ1VChOLE=";
+    hash = "sha256-8VY4RmBIqcwXRHqgFageD2RhvXJFFkucuWvWgPCxhpg=";
   };
 
   build-system = [ setuptools ];

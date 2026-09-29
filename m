From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.portion: 2.6.2 -> 2.6.3
Date: Tue, 29 Sep 2026 23:07:49 +0000
Message-ID: <568422.patch.80291a117324@nixpkgs.nixlore.dev>
In-Reply-To: <568422@nixpkgs.nixlore.dev>
References: <568422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568422/commits/80291a117324b985e34c325cab572df377166f28
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandreDecan/portion/compare/2.6.2...2.6.3

Changelog: https://github.com/AlexandreDecan/portion/blob/2.6.3/CHANGELOG.md
---
 pkgs/development/python-modules/portion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/portion/default.nix b/pkgs/development/python-modules/portion/default.nix
index effffd8f60bd..0d6c30f0ffdb 100644
--- a/pkgs/development/python-modules/portion/default.nix
+++ b/pkgs/development/python-modules/portion/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "portion";
-  version = "2.6.2";
+  version = "2.6.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "AlexandreDecan";
     repo = "portion";
     tag = finalAttrs.version;
-    hash = "sha256-ns9kUoSufegx0I3ag/KVl68ZviEIRx+zPA+BSWq3k80=";
+    hash = "sha256-2v93zKB9oowjklxRTkZtb1yk7XpOA0tEe6f6rQqPerY=";
   };
 
   build-system = [ hatchling ];

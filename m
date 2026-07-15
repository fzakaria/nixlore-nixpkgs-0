From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.seekpath: 2.2.0 -> 2.2.1
Date: Wed, 15 Jul 2026 11:24:29 +0000
Message-ID: <542202.patch.ba67162c8a48@nixpkgs.nixlore.dev>
In-Reply-To: <542202@nixpkgs.nixlore.dev>
References: <542202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542202/commits/ba67162c8a4837f6f0604c5c15dfe676f07df451
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/development/python-modules/seekpath/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 45b2b2eef4a0..e526b3c01bf3 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "seekpath";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "giovannipizzi";
+    owner = "materialscloud-org";
     repo = "seekpath";
     tag = "v${version}";
-    hash = "sha256-mrutQCSSiiLPt0KEohZeYcQ8aw2Jhy02bEvn6Of8w6U=";
+    hash = "sha256-yz9IX68AmFP8P8uzZMKa4d/pdzbOm0IcQsZMvC7MuSU=";
   };
 
   env.LC_ALL = "en_US.utf-8";
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Module to obtain and visualize band paths in the Brillouin zone of crystal structures";
-    homepage = "https://github.com/giovannipizzi/seekpath";
+    homepage = "https://github.com/materialscloud-org/seekpath";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ psyanticy ];
   };

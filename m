From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nox: 2025.11.12 -> 2026.02.09
Date: Thu, 12 Feb 2026 00:39:11 +0000
Message-ID: <489593.patch.2f7f3ef341d0@nixpkgs.nixlore.dev>
In-Reply-To: <489593@nixpkgs.nixlore.dev>
References: <489593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489593/commits/2f7f3ef341d0700b4172ce337ff99dbc068db6a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index e160bb53c32a..c59f6ae26b00 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "nox";
-  version = "2025.11.12";
+  version = "2026.02.09";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "wntrblm";
     repo = "nox";
     tag = version;
-    hash = "sha256-GYVCM4AX18ryODx0GSm0hRwr1wdluqllsc+iEmLTl6U=";
+    hash = "sha256-RaB0q9gCoYqKAI8IzNh5qUd0SrzsPeOa3C6IGxpcbwE=";
   };
 
   build-system = [ hatchling ];
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    tox_to_nox = [
+    tox-to-nox = [
       jinja2
       tox
     ];

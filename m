From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-benedict: 0.40.0 -> 0.40.1
Date: Sat, 24 Oct 2026 19:38:32 +0000
Message-ID: <578462.patch.6b565710bccf@nixpkgs.nixlore.dev>
In-Reply-To: <578462@nixpkgs.nixlore.dev>
References: <578462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578462/commits/6b565710bccfba32d1650d70fcc7faccd1d459a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabiocaccamo/python-benedict/compare/0.40.0...0.40.1

Changelog: https://github.com/fabiocaccamo/python-benedict/blob/0.40.1/CHANGELOG.md
---
 pkgs/development/python-modules/python-benedict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-benedict/default.nix b/pkgs/development/python-modules/python-benedict/default.nix
index cfc62b45a390..4f4c9c35395d 100644
--- a/pkgs/development/python-modules/python-benedict/default.nix
+++ b/pkgs/development/python-modules/python-benedict/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-benedict";
-  version = "0.40.0";
+  version = "0.40.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-benedict";
     tag = finalAttrs.version;
-    hash = "sha256-O0pfDytFNv1C9Km7vqNEgIHML3/s1GC7YnwjgCl5VG8=";
+    hash = "sha256-Nv9QPIPr3yxHQoSGcAzD9j/LfTOFhZoKpVveirDkxss=";
   };
 
   pythonRelaxDeps = [

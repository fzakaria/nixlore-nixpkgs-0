From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pathos: 0.3.4 -> 0.3.5
Date: Thu, 22 Jan 2026 22:03:31 +0000
Message-ID: <482820.patch.02f30d5cd6d5@nixpkgs.nixlore.dev>
In-Reply-To: <482820@nixpkgs.nixlore.dev>
References: <482820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482820/commits/02f30d5cd6d58bc9b593130637029786f899f194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pathos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pathos/default.nix b/pkgs/development/python-modules/pathos/default.nix
index aad1ff0c04ad..f351081d3475 100644
--- a/pkgs/development/python-modules/pathos/default.nix
+++ b/pkgs/development/python-modules/pathos/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pathos";
-  version = "0.3.4";
+  version = "0.3.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "uqfoundation";
     repo = "pathos";
     tag = version;
-    hash = "sha256-oVqWrX40umazNw/ET/s3pKUwvh8ctgF9sS0U8WwFQkA=";
+    hash = "sha256-9ejrHHgSbDrbuq1bktyiKPJnQ1l52ug/lnJJbac7x4s=";
   };
 
   propagatedBuildInputs = [

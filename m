From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.47.0 -> 0.59.0
Date: Sat, 23 Aug 2025 01:59:05 +0000
Message-ID: <436047.patch.74ab541dfb46@nixpkgs.nixlore.dev>
In-Reply-To: <436047@nixpkgs.nixlore.dev>
References: <436047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436047/commits/74ab541dfb460da2c1e7f28aa3cbb6ef472d3c48
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 53fdc785c02b..f9edb2825bd1 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -6,19 +6,19 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fromager";
-  version = "0.47.0";
+  version = "0.59.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = version;
-    hash = "sha256-Jw5fOhY4WOwYG5QPCcsT6+BicGtqz9UrHcpPsPQlOWc=";
+    hash = "sha256-aKoZKpzgJ3e5JRYSSeLmLlji1Fj8omxvwGZfNXDOhLs=";
   };
 
   build-system = with python3.pkgs; [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = with python3.pkgs; [
@@ -32,6 +32,7 @@ python3.pkgs.buildPythonApplication rec {
     pyproject-hooks
     pyyaml
     requests
+    requests-mock
     resolvelib
     rich
     setuptools

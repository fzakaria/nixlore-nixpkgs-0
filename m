From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefect: 3.4.5 -> 3.4.22
Date: Wed, 08 Oct 2025 21:38:34 +0000
Message-ID: <450077.patch.b5b101ae3e18@nixpkgs.nixlore.dev>
In-Reply-To: <450077@nixpkgs.nixlore.dev>
References: <450077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450077/commits/b5b101ae3e1836e392cbb66ef88d01362855f70a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prefect/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
index c7576e57a726..be80257ec2cd 100644
--- a/pkgs/by-name/pr/prefect/package.nix
+++ b/pkgs/by-name/pr/prefect/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "prefect";
-  version = "3.4.5";
+  version = "3.4.22";
   pyproject = true;
 
   # Trying to install from source is challenging
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication rec {
   # Source will be missing sdist, uv.lock, ui artefacts ...
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jS/r5LskvgWLIiMSVMM6jgxVbuolI+w+g5Xq/xPYXOU=";
+    hash = "sha256-S0ank+mQekyFObBLsv28YJyYEPaQ12c6O8jQya69/IQ=";
   };
 
   pythonRelaxDeps = [
@@ -80,6 +80,7 @@ python3Packages.buildPythonApplication rec {
       rfc3339-validator
       rich
       ruamel-yaml
+      semver
       sniffio
       toml
       typing-extensions

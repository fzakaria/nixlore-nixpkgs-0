From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-xcaplib: 2.0.2-unstable-2026-07-09 -> 2.0.3b-unstable-2026-10-18
Date: Fri, 23 Oct 2026 12:46:06 +0000
Message-ID: <577838.patch.85db34572631@nixpkgs.nixlore.dev>
In-Reply-To: <577838@nixpkgs.nixlore.dev>
References: <577838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577838/commits/85db34572631a09b92b149052f1ea9fd4aa8a6fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python3-xcaplib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
index 8abdf07b6f90..01fcd6569200 100644
--- a/pkgs/development/python-modules/python3-xcaplib/default.nix
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -12,14 +12,14 @@
 buildPythonPackage {
   pname = "python3-xcaplib";
   # latest commit is needed for python 3.13 compat.
-  version = "2.0.2-unstable-2026-07-09";
+  version = "2.0.3b-unstable-2026-10-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-xcaplib";
-    rev = "73cc7f405f2a10fd113b5cbbc80e4b3fc5537236";
-    hash = "sha256-67go56VUKbZOyaofpurfN50acpzBrzzmjrGqh7mUKZg=";
+    rev = "77e3ac088e80ef2df48bdac49e6523bdd245bb51";
+    hash = "sha256-UUGvnkSIygPiPXbmgDCIen8y/WpvbYBecENz8ifxjMU=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python3-eventlib: 0.3.0 -> 0.3.1
Date: Sat, 24 Jan 2026 02:58:44 +0000
Message-ID: <483253.patch.5d16bcbce6e9@nixpkgs.nixlore.dev>
In-Reply-To: <483253@nixpkgs.nixlore.dev>
References: <483253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483253/commits/5d16bcbce6e983efca6ff951cfde0c2e5460d85f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python3-eventlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
index db72b957efb4..e3994ff3ac35 100644
--- a/pkgs/development/python-modules/python3-eventlib/default.nix
+++ b/pkgs/development/python-modules/python3-eventlib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "python3-eventlib";
-  version = "0.3.0";
+  version = "0.3.1";
   format = "setuptools";
 
   disabled = !isPy3k;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "AGProjects";
     repo = "python3-eventlib";
     rev = version;
-    hash = "sha256-LFW3rCGa7A8tk6SjgYgjkLQ+72GE2WN8wG+XkXYTAoQ=";
+    hash = "sha256-jN9nn+rI4TJLrEiEIoVxQ3XnXWSws1FenGUfG3doc94=";
   };
 
   propagatedBuildInputs = [

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.gradio-pdf: 0.0.22 -> 0.0.23
Date: Sun, 14 Dec 2025 03:00:52 +0000
Message-ID: <470595.patch.e434fb5db4e7@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/e434fb5db4e76100eb48ba76bfe18308ebea1968
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/freddyaboulton/gradio-pdf/compare/8833e9cd419d2a5eeff98e3ae8cbe690913bcfce...57deb0bd2823a9a75c5da498cc39a85f8fd4ff02
---
 pkgs/development/python-modules/gradio-pdf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gradio-pdf/default.nix b/pkgs/development/python-modules/gradio-pdf/default.nix
index 1b86c84fbef3..26e990d0d275 100644
--- a/pkgs/development/python-modules/gradio-pdf/default.nix
+++ b/pkgs/development/python-modules/gradio-pdf/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "gradio-pdf";
-  version = "0.0.22";
+  version = "0.0.23";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -19,8 +19,8 @@ buildPythonPackage {
     repo = "gradio-pdf";
     # No source release on Pypi
     # No tags on GitHub
-    rev = "8833e9cd419d2a5eeff98e3ae8cbe690913bcfce";
-    hash = "sha256-z9rfVnH2qANDp2ukUGSogADbwqQQzCkB7Cp/04UtEpM=";
+    rev = "57deb0bd2823a9a75c5da498cc39a85f8fd4ff02";
+    hash = "sha256-FzO8jKZw4EBqmsQ0xXqj0lqSHXxKk+rZjuluyNJVPYk=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-test: 0.5.6 -> 0.6.0
Date: Fri, 14 Nov 2025 23:08:39 +0000
Message-ID: <461749.patch.722986ae5f51@nixpkgs.nixlore.dev>
In-Reply-To: <461749@nixpkgs.nixlore.dev>
References: <461749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461749/commits/722986ae5f51046e80cdfd62959835fd6fb29fad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-test/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-test/default.nix b/pkgs/development/python-modules/mkdocs-test/default.nix
index c67d7dde8dac..86ac69ba558d 100644
--- a/pkgs/development/python-modules/mkdocs-test/default.nix
+++ b/pkgs/development/python-modules/mkdocs-test/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-test";
-  version = "0.5.6";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fralau";
     repo = "mkdocs-test";
     tag = "v${version}";
-    hash = "sha256-dUJzjL96OrFukEVMdKxuzjo3FqC72n5zG/SpYmF/Wpg=";
+    hash = "sha256-IP6qL+qR8uYSV5eG7/spiiNtdNghApdiuHBF+8OjPPg=";
   };
 
   build-system = [

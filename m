From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python313Packages.httpie: use pandoc package instead of module
Date: Sat, 16 Aug 2025 11:10:04 +0000
Message-ID: <434200.patch.ffb3d908cdc1@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/ffb3d908cdc172577a7de62e2e3878ff90f9e3af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 5e9aa84435df..a1c3da178f71 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   installShellFiles,
   multidict,
-  pandoc,
+  pkgs,
   pip,
   pygments,
   pytest-httpbin,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
-    pandoc
+    pkgs.pandoc
   ];
 
   dependencies = [

From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: Fix hash to match mutated source
Date: Tue, 23 Sep 2025 07:51:02 +0000
Message-ID: <445443.patch.1b6e2c8dfc71@nixpkgs.nixlore.dev>
In-Reply-To: <445443@nixpkgs.nixlore.dev>
References: <445443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445443/commits/1b6e2c8dfc71f8ed8d3e919b1c0730be6fd72570
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 6d323466d044..4bd8b43e288c 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  commitizen,
   fetchFromGitHub,
   gitMinimal,
   stdenv,
@@ -20,7 +19,7 @@ python3Packages.buildPythonPackage rec {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-vHA+TvKs9TOu/0/FpxLHHbDgshQFhP9Dwe6ZMnUOBKc=";
+    hash = "sha256-4hsKCBJHeRjc519h7KO/X8BJhGuw0N6XmC6u+QEiAnc=";
   };
 
   pythonRelaxDeps = [

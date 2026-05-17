From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.typepy: 1.3.4 -> 2.0.0
Date: Sun, 17 May 2026 06:11:02 +0000
Message-ID: <521166.patch.925b87a5a9f2@nixpkgs.nixlore.dev>
In-Reply-To: <521166@nixpkgs.nixlore.dev>
References: <521166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521166/commits/925b87a5a9f2442977a331dc01131698f4ecf8e2
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typepy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typepy/default.nix b/pkgs/development/python-modules/typepy/default.nix
index 740e6c19d4a5..76eb69da483a 100644
--- a/pkgs/development/python-modules/typepy/default.nix
+++ b/pkgs/development/python-modules/typepy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "typepy";
-  version = "1.3.4";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "typepy";
     tag = "v${version}";
-    hash = "sha256-lgwXoEtv2nBRKiWQH5bDrAIfikKN3cOqcHLEdnSAMpc=";
+    hash = "sha256-QzfzAWQjKQBIVkgH+dPVVhlk717R71DiOhXZyfooJus=";
   };
 
   build-system = [ setuptools-scm ];

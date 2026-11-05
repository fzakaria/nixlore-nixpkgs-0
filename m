From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-glightbox: 0.5.2 -> 0.5.3
Date: Thu, 05 Nov 2026 06:40:08 +0000
Message-ID: <583485.patch.ddc9a636a88d@nixpkgs.nixlore.dev>
In-Reply-To: <583485@nixpkgs.nixlore.dev>
References: <583485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583485/commits/ddc9a636a88d3ab433f49baaa4bc22d8880d44b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-glightbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-glightbox/default.nix b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
index 5baa70cc59be..f302a3849e38 100644
--- a/pkgs/development/python-modules/mkdocs-glightbox/default.nix
+++ b/pkgs/development/python-modules/mkdocs-glightbox/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-glightbox";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blueswen";
     repo = "mkdocs-glightbox";
     tag = "v${version}";
-    hash = "sha256-6HkBeZHBLR3HqWh3WjjCqxR85nQuQqq9+7UwbXOZHRk=";
+    hash = "sha256-1W6CvElPnZ2Sxjf8641G1Rd9gJGEO+OftFmeROdAHvg=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plone-testing: 9.0.7 -> 10.0.0
Date: Sun, 24 May 2026 20:17:36 +0000
Message-ID: <523751.patch.5fad168d0d6d@nixpkgs.nixlore.dev>
In-Reply-To: <523751@nixpkgs.nixlore.dev>
References: <523751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523751/commits/5fad168d0d6d3bde6f8cc2f7c403b7f984b0f264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plone-testing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plone-testing/default.nix b/pkgs/development/python-modules/plone-testing/default.nix
index 75b1b83e77c5..f7cd06dc8a8a 100644
--- a/pkgs/development/python-modules/plone-testing/default.nix
+++ b/pkgs/development/python-modules/plone-testing/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "plone-testing";
-  version = "9.0.7";
+  version = "10.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plone";
     repo = "plone.testing";
     tag = version;
-    hash = "sha256-5DaN0o/EaWwdMvmLW12zdNXJ3p6dowALJ10zrhUT3dA=";
+    hash = "sha256-6QjjshFIfV/w8cT63D/1RVIVauDsGJdy1PRncOYKxHY=";
   };
 
   build-system = [ setuptools ];

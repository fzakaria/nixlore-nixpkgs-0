From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comet-ml: 3.58.9 -> 3.58.12
Date: Mon, 16 Nov 2026 10:31:27 +0000
Message-ID: <588956.patch.309206aa54f2@nixpkgs.nixlore.dev>
In-Reply-To: <588956@nixpkgs.nixlore.dev>
References: <588956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588956/commits/309206aa54f2e9e40b25c7f79228a2b2ebb0a1c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comet-ml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
index 0aa3925bb658..37b13c24b44c 100644
--- a/pkgs/development/python-modules/comet-ml/default.nix
+++ b/pkgs/development/python-modules/comet-ml/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "comet-ml";
-  version = "3.58.9";
+  version = "3.58.12";
   pyproject = true;
 
   # No GitHub repository
   src = fetchPypi {
     pname = "comet_ml";
     inherit (finalAttrs) version;
-    hash = "sha256-5Jb8wcL3lE7zAIVIZ4LETLDh+Q5NiJF5PHxGIM/bv0c=";
+    hash = "sha256-DwuRwSdnOnix4mlbDnxvSDhnKr6Cqi2mSy4jkC5td6w=";
   };
 
   build-system = [

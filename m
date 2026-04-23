From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datasets_3: 3.6.0 -> 5.2.0
Date: Thu, 23 Apr 2026 00:52:17 +0000
Message-ID: <512605.patch.8f516db9c4fb@nixpkgs.nixlore.dev>
In-Reply-To: <512605@nixpkgs.nixlore.dev>
References: <512605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512605/commits/8f516db9c4fbb2b0fca3986a92d18c5aab059c1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/3.nix b/pkgs/development/python-modules/datasets/3.nix
index bf203bd8c34c..d44291290e34 100644
--- a/pkgs/development/python-modules/datasets/3.nix
+++ b/pkgs/development/python-modules/datasets/3.nix
@@ -22,14 +22,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "datasets";
-  version = "3.6.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = finalAttrs.version;
-    hash = "sha256-/xhu0cDKfCEwrp9IzKd0+AeQky1198f9sba/pdutvAk=";
+    hash = "sha256-Qv6pFttmxfpgAfZky+dAjpZgHZLr1n1ySdrWEQnVqgM=";
   };
 
   build-system = [

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gymnasium: 1.2.1 -> 1.2.2
Date: Tue, 04 Nov 2025 20:23:25 +0000
Message-ID: <458584.patch.f30fbcdb2475@nixpkgs.nixlore.dev>
In-Reply-To: <458584@nixpkgs.nixlore.dev>
References: <458584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458584/commits/f30fbcdb2475243e1fdc8e5c963fcb0e8f8d6c88
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/gymnasium/compare/v1.2.1...v1.2.2

Changelog: https://github.com/Farama-Foundation/Gymnasium/releases/tag/v1.2.2
---
 pkgs/development/python-modules/gymnasium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index 79fbf315b7e6..8f1e182d4347 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "gymnasium";
-  version = "1.2.1";
+  version = "1.2.2";
 
   pyproject = true;
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     owner = "Farama-Foundation";
     repo = "gymnasium";
     tag = "v${version}";
-    hash = "sha256-KevA7AW73ppN6KuE0jAE3xfm/1ZWZxHtHbeNM6RC9yI=";
+    hash = "sha256-GD/ZC6BRcsIiVrvTz3j2hg10tbJMfCou/ydUFbC2fc4=";
   };
 
   build-system = [ setuptools ];

From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.stackprinter: 0.2.12 -> 0.2.13
Date: Mon, 27 Apr 2026 09:53:08 +0000
Message-ID: <513966.patch.da8deebda9b6@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/da8deebda9b6e07613c3f1c01762d1022c7148a4
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cknd/stackprinter/releases/tag/0.2.13
Diff: https://github.com/cknd/stackprinter/compare/0.2.12...0.2.13
(cherry picked from commit 64c5a3f73123758907915166a0609975a459eb99)
---
 pkgs/development/python-modules/stackprinter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackprinter/default.nix b/pkgs/development/python-modules/stackprinter/default.nix
index 189cc0ab2641..f4a34a60b3fb 100644
--- a/pkgs/development/python-modules/stackprinter/default.nix
+++ b/pkgs/development/python-modules/stackprinter/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage rec {
   pname = "stackprinter";
-  version = "0.2.12";
+  version = "0.2.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cknd";
     repo = "stackprinter";
     tag = version;
-    hash = "sha256-Offow68i2Nh65sh5ZowlSdV1SKF2RIfwlRv4z1bCu+k=";
+    hash = "sha256-R6s1YBbb52oK1zIQtRR80W+6Ca/gATtC6S3rUEC4Mes=";
   };
 
   build-system = [

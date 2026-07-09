From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msrplib: 0.21.0-unstable-2021-06-01 -> 0.21.0-unstable-2026-07-09
Date: Thu, 09 Jul 2026 23:10:33 +0000
Message-ID: <540140.patch.b307ffe220fe@nixpkgs.nixlore.dev>
In-Reply-To: <540140@nixpkgs.nixlore.dev>
References: <540140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540140/commits/b307ffe220fec523f2d13529d71466d55fbc356f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msrplib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/msrplib/default.nix b/pkgs/development/python-modules/msrplib/default.nix
index c6d769382825..8baa035a0a2e 100644
--- a/pkgs/development/python-modules/msrplib/default.nix
+++ b/pkgs/development/python-modules/msrplib/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonPackage {
   pname = "msrplib";
-  version = "0.21.0-unstable-2021-06-01";
+  version = "0.21.0-unstable-2026-07-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-msrplib";
     # no tag pushed for version 0.21.1 release, and commit title is wrong
-    rev = "5bd069620d436d5a65e1c369e43cc6b88857fb9e";
-    hash = "sha256-z0gF/oQW/h3qiCL1cFWBPK7JYzLCNAD7/dg7HfY4rig=";
+    rev = "1b50e00b2b242be41287b3e3ae3ef02c5a7b96e6";
+    hash = "sha256-HmIuJl/H94GX0caT+uKriz8RMkpzuFgsPPyPhwo3kHM=";
   };
 
   build-system = [

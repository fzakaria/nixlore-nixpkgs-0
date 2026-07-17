From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.2.13 -> 2.2.19
Date: Fri, 17 Jul 2026 08:11:45 +0000
Message-ID: <542849.patch.2584e548fd8d@nixpkgs.nixlore.dev>
In-Reply-To: <542849@nixpkgs.nixlore.dev>
References: <542849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542849/commits/2584e548fd8d5ada733e4e27a043a0715e3edd4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 139a978f3130..3e768cd2df93 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.2.13";
+  version = "2.2.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-m+LCtC80uBAPv2LYhYcMFkI7ZJ6y32BinoiABpmKykM=";
+    hash = "sha256-US9Dp7XhNIXrJontPvKxCp0BwSbmWqQzmxkQPgGsmiA=";
   };
 
   build-system = [ setuptools ];

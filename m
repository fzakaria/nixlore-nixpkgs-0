From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrypt: 0.8.27 -> 0.8.29
Date: Sun, 03 Aug 2025 12:51:08 +0000
Message-ID: <430625.patch.8de23c95f94a@nixpkgs.nixlore.dev>
In-Reply-To: <430625@nixpkgs.nixlore.dev>
References: <430625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430625/commits/8de23c95f94ac33ba6310f203a83287de3687017
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scrypt/default.nix b/pkgs/development/python-modules/scrypt/default.nix
index df3ad53ff9cb..431d1e0da634 100644
--- a/pkgs/development/python-modules/scrypt/default.nix
+++ b/pkgs/development/python-modules/scrypt/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "scrypt";
-  version = "0.8.27";
+  version = "0.8.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holgern";
     repo = "py-scrypt";
     tag = "v${version}";
-    hash = "sha256-r5tXRq4VFieqw3Plx6W5imDIeGIldW1BREdm6/Kav3M=";
+    hash = "sha256-vO7TLLF+TMp8sr55sLaUWA9erwaHj5YipqchmIX6EOE=";
   };
 
   build-system = [ setuptools ];

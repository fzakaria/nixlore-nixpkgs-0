From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyside6-qtads: 5.0.0 -> 5.1.1.1
Date: Thu, 06 Aug 2026 22:25:22 +0000
Message-ID: <550020.patch.925d92e4a392@nixpkgs.nixlore.dev>
In-Reply-To: <550020@nixpkgs.nixlore.dev>
References: <550020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550020/commits/925d92e4a39249c27b67a2df944446ef3a56a64c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyside6-qtads/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6-qtads/default.nix b/pkgs/development/python-modules/pyside6-qtads/default.nix
index 224cb933d1c8..5271ae4eddd0 100644
--- a/pkgs/development/python-modules/pyside6-qtads/default.nix
+++ b/pkgs/development/python-modules/pyside6-qtads/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyside6-qtads";
-  version = "5.0.0";
+  version = "5.1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mborgerson";
     repo = "pyside6_qtads";
     tag = "v${version}";
-    hash = "sha256-pSgDdfOuEnluiKKnCJjxVZbQwZld4tr7G2S8ZZXJkvo=";
+    hash = "sha256-huYHkaUpwVm4ZZSLJGKIjDqy6q9VYdYZroGmoBMyNaY=";
     fetchSubmodules = true;
   };
 

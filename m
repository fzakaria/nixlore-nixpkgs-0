From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydemumble: 0.0.1 -> 0.1.2
Date: Wed, 15 Jul 2026 18:37:45 +0000
Message-ID: <542322.patch.909349e2afa5@nixpkgs.nixlore.dev>
In-Reply-To: <542322@nixpkgs.nixlore.dev>
References: <542322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542322/commits/909349e2afa55928b2db27a3921c323912daeb45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydemumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydemumble/default.nix b/pkgs/development/python-modules/pydemumble/default.nix
index 5ddb540b7963..411c4499151b 100644
--- a/pkgs/development/python-modules/pydemumble/default.nix
+++ b/pkgs/development/python-modules/pydemumble/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pydemumble";
-  version = "0.0.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "pydemumble";
     tag = "v${version}";
-    hash = "sha256-JAUMTOYGHu64L0zLK2dzf0poHrGGiE29WoAR5kRsR+s=";
+    hash = "sha256-c6jKnWsB8Do076eiMQXNo0JNCiLNh9iMohEnBAf+YW8=";
     fetchSubmodules = true;
   };
 

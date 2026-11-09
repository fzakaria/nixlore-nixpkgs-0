From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tqdm: 4.70.0.20260906 -> 4.70.0.20261106
Date: Mon, 09 Nov 2026 10:50:19 +0000
Message-ID: <585381.patch.eb8b18f3c452@nixpkgs.nixlore.dev>
In-Reply-To: <585381@nixpkgs.nixlore.dev>
References: <585381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585381/commits/eb8b18f3c452b2503761977ac0db0dfa655b6435
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tqdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tqdm/default.nix b/pkgs/development/python-modules/types-tqdm/default.nix
index 712a7ec4ed49..6a8cf2d7f2dc 100644
--- a/pkgs/development/python-modules/types-tqdm/default.nix
+++ b/pkgs/development/python-modules/types-tqdm/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-tqdm";
-  version = "4.70.0.20260906";
+  version = "4.70.0.20261106";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tqdm";
     inherit (finalAttrs) version;
-    hash = "sha256-ZYHcmWFSqH1Rzi6haRaRh//AqW2s24rb3vKcvujB5jE=";
+    hash = "sha256-TgthcxYkyEMOYN7XBepPQnDDepJj0Z1plGN1pSLvnnk=";
   };
 
   build-system = [ setuptools ];

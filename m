From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybraendstofpriser: 2.2.0 -> 2.3.1
Date: Sat, 14 Nov 2026 23:16:45 +0000
Message-ID: <588392.patch.44678ae732a7@nixpkgs.nixlore.dev>
In-Reply-To: <588392@nixpkgs.nixlore.dev>
References: <588392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588392/commits/44678ae732a738c9f6e99ae2059aac1501eafa54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pybraendstofpriser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
index 654462339877..fe7cf9e6637f 100644
--- a/pkgs/development/python-modules/pybraendstofpriser/default.nix
+++ b/pkgs/development/python-modules/pybraendstofpriser/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybraendstofpriser";
-  version = "2.2.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pybraendstofpriser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U3apX4t4c4Gb14b9KznVJdYmlGyuzjG6fzpseT1v2+U=";
+    hash = "sha256-qS3qO7dnGkcTe9s21Ob4K1LicW0cbqJchtVvPAB7PfM=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gftools: 0.10.4 -> 0.10.7
Date: Sat, 31 Oct 2026 00:52:04 +0000
Message-ID: <581210.patch.7a5bcdc905a0@nixpkgs.nixlore.dev>
In-Reply-To: <581210@nixpkgs.nixlore.dev>
References: <581210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581210/commits/7a5bcdc905a06af9633e5fecdaf2115bc636271b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index b6f34a61b59d..ca0596e09e8b 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,7 +60,7 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.4";
+  version = "0.10.7";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-vy7OToJcTsTbCqOuaPxxoz0yL8CIMMFJSXLzeKD3ZY8=";
+    hash = "sha256-OBPVr5hM4SMlCP1aBAOt/fwV4/bFQwgqTQEu0feUYtI=";
   };
 
   postPatch = ''

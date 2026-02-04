From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arelle: 2.38.7 -> 2.38.9
Date: Wed, 04 Feb 2026 00:24:42 +0000
Message-ID: <486771.patch.9a75d668d6f2@nixpkgs.nixlore.dev>
In-Reply-To: <486771@nixpkgs.nixlore.dev>
References: <486771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486771/commits/9a75d668d6f29098d64c9e651c9a29088c97f5be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index ec4f7521fe4b..6db0b3e0f466 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -52,14 +52,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arelle${lib.optionalString (!gui) "-headless"}";
-  version = "2.38.7";
+  version = "2.38.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Arelle";
     repo = "Arelle";
     tag = finalAttrs.version;
-    hash = "sha256-9ARMEXqoiBuAnj8hRrA1PqArmTMmRMP1BwASekOTQoc=";
+    hash = "sha256-Y259DHwQetVXiJA3iPGe8pB1g/JrZ01kW4kI8hxtMNg=";
   };
 
   outputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-gettext: 1.1.1 -> 1.1.2
Date: Wed, 26 Aug 2026 14:20:17 +0000
Message-ID: <556744.patch.3e7bd96f82f0@nixpkgs.nixlore.dev>
In-Reply-To: <556744@nixpkgs.nixlore.dev>
References: <556744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556744/commits/3e7bd96f82f0203e11d40d43de988fc48ccc58c8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 692f9fbd60a5a1758ba4f686ccca5dfa431fb478)
---
 pkgs/development/python-modules/hatch-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-gettext/default.nix b/pkgs/development/python-modules/hatch-gettext/default.nix
index 743cdbaf3f63..87db6fb6f1cb 100644
--- a/pkgs/development/python-modules/hatch-gettext/default.nix
+++ b/pkgs/development/python-modules/hatch-gettext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-gettext";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hdYwDKRzv3iRoKUtPssOL2t4iPPsK+wlSydbMOeFyUs=";
+    hash = "sha256-EPyG9RYVdxEvgfHLb18zNCe5Wk6he+QAzxVCsNWu56k=";
   };
 
   build-system = [

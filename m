From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-argparse-manpage: 1.0.2 -> 1.0.3
Date: Tue, 24 Nov 2026 03:47:59 +0000
Message-ID: <592411.patch.e3ee6a6eb67e@nixpkgs.nixlore.dev>
In-Reply-To: <592411@nixpkgs.nixlore.dev>
References: <592411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592411/commits/e3ee6a6eb67e5ec3e546030943bdc8df1f3ee26c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76ed8ed2f8e59a2f219527e51182b8bdcad38e59)
---
 .../python-modules/hatch-argparse-manpage/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
index 74103f6a1bd8..fb15b0d180b2 100644
--- a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
+++ b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-argparse-manpage";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-argparse-manpage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+0X/+jWKcgwhXqli9AD208ITQUyvlqeXMbEr/bTYAM0=";
+    hash = "sha256-5ACbZ6XOVPkS1BLryKNtvLFjYylVrUhjsnm4LO5Mrks=";
   };
 
   build-system = [

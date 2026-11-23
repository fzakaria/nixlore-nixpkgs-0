From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-argparse-manpage: 1.0.2 -> 1.0.3
Date: Mon, 23 Nov 2026 07:24:59 +0000
Message-ID: <591994.patch.76ed8ed2f8e5@nixpkgs.nixlore.dev>
In-Reply-To: <591994@nixpkgs.nixlore.dev>
References: <591994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591994/commits/76ed8ed2f8e59a2f219527e51182b8bdcad38e59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

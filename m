From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-argparse-manpage: 1.0.3 -> 1.0.4
Date: Thu, 03 Dec 2026 18:02:29 +0000
Message-ID: <597146.patch.be58e83071da@nixpkgs.nixlore.dev>
In-Reply-To: <597146@nixpkgs.nixlore.dev>
References: <597146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597146/commits/be58e83071da263cb465147d1d1ad791ea958fd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fab332dfa5e5894664f0bc342ce44a622cc50ed4)
---
 .../python-modules/hatch-argparse-manpage/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
index fb15b0d180b2..32f1b84363b3 100644
--- a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
+++ b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-argparse-manpage";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-argparse-manpage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ACbZ6XOVPkS1BLryKNtvLFjYylVrUhjsnm4LO5Mrks=";
+    hash = "sha256-OmZZM9TucKmLiGsAXmQ1iASG/7zvHw1ZU54P0o190Lg=";
   };
 
   build-system = [

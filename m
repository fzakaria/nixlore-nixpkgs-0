From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-argparse-manpage: 1.0.1 -> 1.0.2
Date: Wed, 26 Aug 2026 14:21:30 +0000
Message-ID: <556745.patch.7c5ee13ed1dd@nixpkgs.nixlore.dev>
In-Reply-To: <556745@nixpkgs.nixlore.dev>
References: <556745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556745/commits/7c5ee13ed1dd4aecf785bb97b5224851dad604e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfdf25deef7ea6ce4cca533262334ac431cf412a)
---
 .../python-modules/hatch-argparse-manpage/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
index a0efb0bac9f6..74103f6a1bd8 100644
--- a/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
+++ b/pkgs/development/python-modules/hatch-argparse-manpage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-argparse-manpage";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-argparse-manpage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wkMLbbOkIRO83byUTJRYAS7uTYc2weL/viH1fI8xYh0=";
+    hash = "sha256-+0X/+jWKcgwhXqli9AD208ITQUyvlqeXMbEr/bTYAM0=";
   };
 
   build-system = [

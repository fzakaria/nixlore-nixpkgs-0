From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.aioproxmox: 0.1.5 -> 0.2.1
Date: Tue, 08 Dec 2026 00:26:59 +0000
Message-ID: <599026.patch.3aefbf3d4c26@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/3aefbf3d4c26dffd73c7ffa8d7b9055daedab086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/compatech/aioproxmox/compare/v0.1.5...v0.2.1

Changelog: https://github.com/compatech/aioproxmox/releases/tag/v0.2.1
---
 pkgs/development/python-modules/aioproxmox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioproxmox/default.nix b/pkgs/development/python-modules/aioproxmox/default.nix
index f9a16050eb8c..b28c698941c3 100644
--- a/pkgs/development/python-modules/aioproxmox/default.nix
+++ b/pkgs/development/python-modules/aioproxmox/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioproxmox";
-  version = "0.1.5";
+  version = "0.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "compatech";
     repo = "aioproxmox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6ZfYZobh2CspIqzaJ5bmkFlONnavukeAs6SNzFzihl4=";
+    hash = "sha256-atqcJZUF4gbRXXah4V4wVm4MidPEbvPHqkWP8Ay4yCM=";
   };
 
   postPatch = ''

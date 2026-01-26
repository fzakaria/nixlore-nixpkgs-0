From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.finetuning-scheduler: 2.10.0 -> 2.10.0.post0
Date: Mon, 26 Jan 2026 21:33:46 +0000
Message-ID: <484160.patch.9cbdbd104911@nixpkgs.nixlore.dev>
In-Reply-To: <484160@nixpkgs.nixlore.dev>
References: <484160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484160/commits/9cbdbd104911bd58d7310fbe0d6977f2be5dddf7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/v2.10.0...v2.10.0.post0

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.10.0.post0/CHANGELOG.md
---
 .../python-modules/finetuning-scheduler/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 234c8fa86ddb..1acc05560ea2 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "finetuning-scheduler";
-  version = "2.10.0";
+  version = "2.10.0.post0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O8M0CW71DLDfpL35LbVZjtjOB+pdNvGOAYD4miM8jtM=";
+    hash = "sha256-OeIpbxEjhvUzToy1jH9JcontSMfeozFjisTJCa0f4P0=";
   };
 
   build-system = [ setuptools ];

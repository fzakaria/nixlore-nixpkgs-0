From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flowjax: 17.2.1 -> 18.0.0
Date: Sat, 31 Jan 2026 21:30:19 +0000
Message-ID: <485735.patch.32d2ba3f87f6@nixpkgs.nixlore.dev>
In-Reply-To: <485735@nixpkgs.nixlore.dev>
References: <485735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485735/commits/32d2ba3f87f6c81421ff4a168daa0669e9c9956b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielward27/flowjax/compare/v17.2.1...v18.0.0

Changelog: https://github.com/danielward27/flowjax/releases/tag/v18.0.0
---
 pkgs/development/python-modules/flowjax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flowjax/default.nix b/pkgs/development/python-modules/flowjax/default.nix
index 4dced1781ef9..b7d66bd711a6 100644
--- a/pkgs/development/python-modules/flowjax/default.nix
+++ b/pkgs/development/python-modules/flowjax/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flowjax";
-  version = "17.2.1";
+  version = "18.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "flowjax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ghK3CxBlybajsvhjzjyDapUC71JwMz+njHn4hAztVUM=";
+    hash = "sha256-c7KuU5SQe3NIkcYCRHJXk2dkAWUXp6l37nci5qX1s38=";
   };
 
   build-system = [

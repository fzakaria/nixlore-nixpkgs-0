From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modelscope-hub: 0.1.8 -> 0.2.0
Date: Sun, 02 Aug 2026 09:33:00 +0000
Message-ID: <548375.patch.a8371cb93e75@nixpkgs.nixlore.dev>
In-Reply-To: <548375@nixpkgs.nixlore.dev>
References: <548375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548375/commits/a8371cb93e75db33e64e1e90d400894429055843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/modelscope/modelscope_hub/compare/v0.1.8...v0.2.0
---
 pkgs/development/python-modules/modelscope-hub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/modelscope-hub/default.nix b/pkgs/development/python-modules/modelscope-hub/default.nix
index 2ca9a4a50463..9f204588096d 100644
--- a/pkgs/development/python-modules/modelscope-hub/default.nix
+++ b/pkgs/development/python-modules/modelscope-hub/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "modelscope-hub";
-  version = "0.1.8";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelscope";
     repo = "modelscope_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SYMgQGKBV+VzncDtQSCekDRfnLMUenbNbE2qGtAOO8w=";
+    hash = "sha256-8q4Oz8WGVavrS1afolr8DYR7ATQSzssCgZpp+bdxbng=";
   };
 
   build-system = [ setuptools ];

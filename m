From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/94] python3Packages.iamdata: 0.1.202602271 -> 0.1.202602281
Date: Sun, 01 Mar 2026 11:34:01 +0000
Message-ID: <495495.patch.d5efda27a22e@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/d5efda27a22e2954fddd641561e8a1f9bb552c23
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602271...v0.1.202602281

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602281
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 15f63678724b..1be568fc5400 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602271";
+  version = "0.1.202602281";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lyYwH2P3MVUPx9D9faO3eBoxnwFAoNor/m5CbuMwL+0=";
+    hash = "sha256-Qhn8/9ZP2z0uh0OC+pmnzhygFbVardgJGHlB6H02GCg=";
   };
 
   __darwinAllowLocalNetworking = true;

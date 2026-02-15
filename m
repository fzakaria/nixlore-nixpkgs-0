From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202602131 -> 0.1.202602141
Date: Sun, 15 Feb 2026 12:33:47 +0000
Message-ID: <490651.patch.e279e557c890@nixpkgs.nixlore.dev>
In-Reply-To: <490651@nixpkgs.nixlore.dev>
References: <490651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490651/commits/e279e557c89067326cc0a1029d3988c52262d7b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602131...v0.1.202602141

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602141
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index efd6b6dd758d..cf1ed2844b3c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602131";
+  version = "0.1.202602141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-52/atyFcRD9isvqVL2aIzSAB/U18aCKNJq9n/BZpDRw=";
+    hash = "sha256-x51f35pTyCnqLC7lQv1cIti+hXKK3TLzz0IUR/5durI=";
   };
 
   __darwinAllowLocalNetworking = true;

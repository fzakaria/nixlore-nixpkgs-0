From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610051 -> 0.1.202610061
Date: Tue, 06 Oct 2026 06:13:31 +0000
Message-ID: <570777.patch.a56d7467164f@nixpkgs.nixlore.dev>
In-Reply-To: <570777@nixpkgs.nixlore.dev>
References: <570777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570777/commits/a56d7467164f7bbd72eb4cd578ddafde59b50a57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610051...v0.1.202610061

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610061
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index efe3b25bed13..1fac8f8fb588 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610051";
+  version = "0.1.202610061";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oulL6qxBturGr41eExD/l8xldTX6BpiljDNlAkncyRo=";
+    hash = "sha256-PPTBpcEAxXLCqkd+ZKVQaZ4n68f3icyy5YtyrBDCoJ0=";
   };
 
   __darwinAllowLocalNetworking = true;

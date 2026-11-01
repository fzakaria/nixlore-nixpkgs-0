From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610311 -> 0.1.202611011
Date: Sun, 01 Nov 2026 11:18:45 +0000
Message-ID: <581713.patch.a928419a5562@nixpkgs.nixlore.dev>
In-Reply-To: <581713@nixpkgs.nixlore.dev>
References: <581713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581713/commits/a928419a55625e9c5368fb10128275fb91c67e19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610311...v0.1.202611011

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202611011
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index a5ff2428bd6a..b1a61ad04bbd 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610311";
+  version = "0.1.202611011";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wLNQe8Hmzol/NZjOjAKND884nrcxCypFndG6mSho+fo=";
+    hash = "sha256-Ktpwz1ArRIfgapK8Ql51uNMLfAfCUF5qdk6VqcdnOz8=";
   };
 
   __darwinAllowLocalNetworking = true;

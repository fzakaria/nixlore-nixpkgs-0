From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611201 -> 0.1.202611221
Date: Sun, 22 Nov 2026 09:24:51 +0000
Message-ID: <591661.patch.d8c86378c2a4@nixpkgs.nixlore.dev>
In-Reply-To: <591661@nixpkgs.nixlore.dev>
References: <591661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591661/commits/d8c86378c2a40026b814c8f1e220d2e5ba8339ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611201...v0.1.202611221

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611221
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 87e96122a1c0..732231977e77 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611201";
+  version = "0.1.202611221";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gegJ0R4Wlb1LqhlLYKFxALse+cJEtWpV6A5QndiB0cI=";
+    hash = "sha256-MPjkcRAp23X9+bKf64J15jGgvzzq64F1EZu4FnK1WD0=";
   };
 
   __darwinAllowLocalNetworking = true;

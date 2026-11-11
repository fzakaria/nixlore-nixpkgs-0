From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611101 -> 0.1.202611111
Date: Wed, 11 Nov 2026 08:24:02 +0000
Message-ID: <586608.patch.164e49ff7597@nixpkgs.nixlore.dev>
In-Reply-To: <586608@nixpkgs.nixlore.dev>
References: <586608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586608/commits/164e49ff7597a866db01d7cb950809712a026412
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611101...v0.1.202611111

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611111
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 235ba8774c9f..758702e31394 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611101";
+  version = "0.1.202611111";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H+mQGeCRtYwBnqfXIza5nnkQFWOHwfEOaGLgR67PCX8=";
+    hash = "sha256-gLCZXJBOvH6eb2BS07Z3r9s5q1u23nRTpSwmx49C7lQ=";
   };
 
   __darwinAllowLocalNetworking = true;

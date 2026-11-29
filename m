From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611281 -> 0.1.202611291
Date: Sun, 29 Nov 2026 10:19:52 +0000
Message-ID: <594972.patch.aa3043458a26@nixpkgs.nixlore.dev>
In-Reply-To: <594972@nixpkgs.nixlore.dev>
References: <594972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594972/commits/aa3043458a2631081ef6338a830a4425d7972ed5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611281...v0.1.202611291

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611291
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b8802ccfb79b..f8cca444b592 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611281";
+  version = "0.1.202611291";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fw8MeoENpjqKO4+zXfRFCjmMGsw3KiRL2d4e+QYm5yE=";
+    hash = "sha256-9yA2rryrDDxKLZdomUxwtyF/3YLNq1T0MiBk+Ci4JlI=";
   };
 
   __darwinAllowLocalNetworking = true;

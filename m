From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgraph-sdk: 1.66.0 -> 1.67.0
Date: Fri, 04 Dec 2026 11:12:02 +0000
Message-ID: <597466.patch.492e83c6a449@nixpkgs.nixlore.dev>
In-Reply-To: <597466@nixpkgs.nixlore.dev>
References: <597466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597466/commits/492e83c6a4499d6ef9d30fa2d5903ba6848f8730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoftgraph/msgraph-sdk-python/compare/v1.66.0...v1.67.0

Changelog: https://github.com/microsoftgraph/msgraph-sdk-python/blob/v1.67.0/CHANGELOG.md
---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index a264ccd93d17..c9b5e10064f8 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msgraph-sdk";
-  version = "1.66.0";
+  version = "1.67.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rn+I9XBgWSIBUpRQsC3bA+6BySr60mVmufsoL24Sj5I=";
+    hash = "sha256-/J93qyIdGcYssIxi986FusUzUFHW+9kHrCzGKWfSaAM=";
   };
 
   build-system = [ flit-core ];

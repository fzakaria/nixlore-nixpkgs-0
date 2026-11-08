From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611071 -> 0.1.202611081
Date: Sun, 08 Nov 2026 23:39:51 +0000
Message-ID: <585182.patch.de7f4992ac5b@nixpkgs.nixlore.dev>
In-Reply-To: <585182@nixpkgs.nixlore.dev>
References: <585182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585182/commits/de7f4992ac5b3a63d854370741710c23d5d8fe53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611071...v0.1.202611081

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611081
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4030094637f9..240cb459c4c7 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611071";
+  version = "0.1.202611081";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+upAiGrPIwuqCpO6vzWu8fLa8kmvxiStYGyh5frJUc=";
+    hash = "sha256-0aC/mk7fsJPcpyr2lZp3kh6g+a2tqGezwmcpjKWazVM=";
   };
 
   __darwinAllowLocalNetworking = true;

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611091 -> 0.1.202611101
Date: Tue, 10 Nov 2026 07:25:26 +0000
Message-ID: <585964.patch.da88d11876ff@nixpkgs.nixlore.dev>
In-Reply-To: <585964@nixpkgs.nixlore.dev>
References: <585964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585964/commits/da88d11876ff1d832a5e54032a0a791850b98d6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611091...v0.1.202611101

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 48c0ed7c2d0a..235ba8774c9f 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611091";
+  version = "0.1.202611101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oabcwSJuK7UHmN7/q2cusU3k9zc4Lfhwj4WBumsB5zA=";
+    hash = "sha256-H+mQGeCRtYwBnqfXIza5nnkQFWOHwfEOaGLgR67PCX8=";
   };
 
   __darwinAllowLocalNetworking = true;

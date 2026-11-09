From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611081 -> 0.1.202611091
Date: Mon, 09 Nov 2026 07:38:58 +0000
Message-ID: <585298.patch.63fdb2f8b588@nixpkgs.nixlore.dev>
In-Reply-To: <585298@nixpkgs.nixlore.dev>
References: <585298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585298/commits/63fdb2f8b588d404f02dddaec23b3df6b7881893
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611081...v0.1.202611091

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611091
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 240cb459c4c7..48c0ed7c2d0a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611081";
+  version = "0.1.202611091";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0aC/mk7fsJPcpyr2lZp3kh6g+a2tqGezwmcpjKWazVM=";
+    hash = "sha256-oabcwSJuK7UHmN7/q2cusU3k9zc4Lfhwj4WBumsB5zA=";
   };
 
   __darwinAllowLocalNetworking = true;

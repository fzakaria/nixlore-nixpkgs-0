From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202512101 -> 0.1.202512111
Date: Thu, 11 Dec 2025 13:37:14 +0000
Message-ID: <469899.patch.618cbc22e289@nixpkgs.nixlore.dev>
In-Reply-To: <469899@nixpkgs.nixlore.dev>
References: <469899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469899/commits/618cbc22e289c803fd898872c0c3bea433621dda
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512101...v0.1.202512111

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512111
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 20712b62441c..8a789969500a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512101";
+  version = "0.1.202512111";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-x5lKOiA5Ljzqq77N88pBP2BjHtAc7QS3tPNYpGKg2JE=";
+    hash = "sha256-4bOrVi8RpoVw+jzB7pMUnFx6FtyICCaVL4gO1ljJGsI=";
   };
 
   __darwinAllowLocalNetworking = true;

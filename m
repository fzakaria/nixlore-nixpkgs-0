From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202612011 -> 0.1.202612021
Date: Wed, 02 Dec 2026 07:58:14 +0000
Message-ID: <596470.patch.994ae4d5b46d@nixpkgs.nixlore.dev>
In-Reply-To: <596470@nixpkgs.nixlore.dev>
References: <596470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596470/commits/994ae4d5b46d378caa98435c6c6482f9de83244d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612011...v0.1.202612021

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612021
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 55c414291a2f..05a75d75110f 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612011";
+  version = "0.1.202612021";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+hEpA2MK6yIQ2oLnDs/guoqSjroxmJl2HK3/6fH5xGk=";
+    hash = "sha256-WjzGGtUkLfz9jjmfIZs7mcy37re/JGRv+qP6ZphkjTw=";
   };
 
   __darwinAllowLocalNetworking = true;

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611151 -> 0.1.202611161
Date: Mon, 16 Nov 2026 08:42:07 +0000
Message-ID: <588932.patch.141da05ec131@nixpkgs.nixlore.dev>
In-Reply-To: <588932@nixpkgs.nixlore.dev>
References: <588932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588932/commits/141da05ec131350d17ca94f655572332518abff7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611151...v0.1.202611161

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611161
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 882da81453ba..702c59917c19 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611151";
+  version = "0.1.202611161";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bd6M8Z0MDhhGVqnFjtO7UBf4mRENp/lT9pVIpB+VBMA=";
+    hash = "sha256-mZXTcU8y7JXZ0hOkq5lJzz4DU88BXII70+/3RhjKo0Q=";
   };
 
   __darwinAllowLocalNetworking = true;

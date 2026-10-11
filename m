From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msgraph-sdk: 1.63.0 -> 1.64.0
Date: Sun, 11 Oct 2026 11:10:23 +0000
Message-ID: <572770.patch.ea5303594ce9@nixpkgs.nixlore.dev>
In-Reply-To: <572770@nixpkgs.nixlore.dev>
References: <572770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572770/commits/ea5303594ce907ce2a6d2e851dbc906405683164
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoftgraph/msgraph-sdk-python/compare/v1.63.0...v1.64.0

Changelog: https://github.com/microsoftgraph/msgraph-sdk-python/blob/v1.64.0/CHANGELOG.md
---
 pkgs/development/python-modules/msgraph-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgraph-sdk/default.nix b/pkgs/development/python-modules/msgraph-sdk/default.nix
index 9a34b39acc2a..f28f426cb497 100644
--- a/pkgs/development/python-modules/msgraph-sdk/default.nix
+++ b/pkgs/development/python-modules/msgraph-sdk/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msgraph-sdk";
-  version = "1.63.0";
+  version = "1.64.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4ykHcF7qVLQFS0xwdBfFq0VJZ2fhRZe6YYeAhnWxMtA=";
+    hash = "sha256-LERYtUf3IrDkIsPrzfRVTl93aQLFn9QVbbbYZbTgHSw=";
   };
 
   build-system = [ flit-core ];

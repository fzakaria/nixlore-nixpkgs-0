From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202512021 -> 0.1.202512031
Date: Tue, 02 Dec 2025 15:31:39 +0000
Message-ID: <467167.patch.ae23e153a933@nixpkgs.nixlore.dev>
In-Reply-To: <467167@nixpkgs.nixlore.dev>
References: <467167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467167/commits/ae23e153a933ae8472395e73b0be2ffe22ee7848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512021...v0.1.202512031

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512031
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e1983df69e40..3bf77da5c93e 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512021";
+  version = "0.1.202512031";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-ppNMCd80J1Vi/FTPzsASk4Kjyedi1i9es4HerqWOL04=";
+    hash = "sha256-x0+zE4xpK4ZOHhl/yyVN/w4G69iS7WCzAPghaFo0r+I=";
   };
 
   __darwinAllowLocalNetworking = true;

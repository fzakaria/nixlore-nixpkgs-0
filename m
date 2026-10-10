From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610071 -> 0.1.202610101
Date: Sat, 10 Oct 2026 07:42:25 +0000
Message-ID: <572375.patch.16ebd4495092@nixpkgs.nixlore.dev>
In-Reply-To: <572375@nixpkgs.nixlore.dev>
References: <572375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572375/commits/16ebd44950926f7a1522c33a67f3a00eca0321d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610071...v0.1.202610101

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 75e23b04e1e0..a3beb2d06cda 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610071";
+  version = "0.1.202610101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-asEqtdkaXmDhKnvbn63xZ/JrT6RBdus+bSs5tMAOYyA=";
+    hash = "sha256-NVC45Tp53PqZ8oiiaf9OfKP3TP5UNjubhI0HktImLvk=";
   };
 
   __darwinAllowLocalNetworking = true;

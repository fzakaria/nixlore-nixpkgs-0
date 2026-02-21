From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202602191 -> 0.1.202602201
Date: Sat, 21 Feb 2026 08:13:00 +0000
Message-ID: <492695.patch.65833a545f3d@nixpkgs.nixlore.dev>
In-Reply-To: <492695@nixpkgs.nixlore.dev>
References: <492695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492695/commits/65833a545f3d562759f3251a4d026caf2e9cd1ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602191...v0.1.202602201

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602201
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 6f41f95fdb7e..e95f7205f2be 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602191";
+  version = "0.1.202602201";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvfJith7JfwO6lO57K3y98vqGHkEiEzmfM0WAktufck=";
+    hash = "sha256-ibtNY6Kim3JhnZxMKiPWfZPHudN6iXCWXW272Sy+UgI=";
   };
 
   __darwinAllowLocalNetworking = true;

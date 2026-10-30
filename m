From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610291 -> 0.1.202610301
Date: Fri, 30 Oct 2026 08:23:08 +0000
Message-ID: <580827.patch.95c92684a8fe@nixpkgs.nixlore.dev>
In-Reply-To: <580827@nixpkgs.nixlore.dev>
References: <580827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580827/commits/95c92684a8feda7d633fdf43e34eef08b283f261
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610291...v0.1.202610301

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610301
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index d87d0b00e074..6231ca306466 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610291";
+  version = "0.1.202610301";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eNx7LVM1pp3o8rpd5C1zDAX3poYPbIeg3KLwYfvjdBs=";
+    hash = "sha256-sIv7u7UvAqFxYLrHdN+d7+cfIqQOgpfTCuQhDNfBUTI=";
   };
 
   __darwinAllowLocalNetworking = true;

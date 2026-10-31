From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610301 -> 0.1.202610311
Date: Sat, 31 Oct 2026 10:51:21 +0000
Message-ID: <581337.patch.2d66f26f2c50@nixpkgs.nixlore.dev>
In-Reply-To: <581337@nixpkgs.nixlore.dev>
References: <581337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581337/commits/2d66f26f2c50ba1980f2ed16ebdbf97cea8d6e49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610301...v0.1.202610311

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610311
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 6231ca306466..a5ff2428bd6a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610301";
+  version = "0.1.202610311";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sIv7u7UvAqFxYLrHdN+d7+cfIqQOgpfTCuQhDNfBUTI=";
+    hash = "sha256-wLNQe8Hmzol/NZjOjAKND884nrcxCypFndG6mSho+fo=";
   };
 
   __darwinAllowLocalNetworking = true;

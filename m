From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202602041 -> 0.1.202602051
Date: Thu, 05 Feb 2026 08:13:16 +0000
Message-ID: <487158.patch.8cb17f58d859@nixpkgs.nixlore.dev>
In-Reply-To: <487158@nixpkgs.nixlore.dev>
References: <487158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487158/commits/8cb17f58d859a0f6065e308aefe7f803d4bda1d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602041...v0.1.202602051

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602051
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index dec2f2eacda9..624269e4e172 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602041";
+  version = "0.1.202602051";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zk26gaB1KXhFzRVTsSBzV0x5sFoemu0FZi1fonSfN7A=";
+    hash = "sha256-XdgvVaxUuHjWALQZ60dPCZJZhifCUcqnWVCt7LdLxe0=";
   };
 
   __darwinAllowLocalNetworking = true;

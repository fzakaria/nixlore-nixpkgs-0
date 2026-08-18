From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.pulumi-aws: 7.24.0 -> 7.43.0
Date: Tue, 18 Aug 2026 19:11:36 +0000
Message-ID: <554025.patch.0a5e0a6c77bb@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/0a5e0a6c77bb62d308e8a25130270335fb7deecb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pulumi/pulumi-aws/compare/v7.24.0...v7.43.0

Changelog: https://github.com/pulumi/pulumi-aws/releases/tag/v7.43.0
---
 pkgs/development/python-modules/pulumi-aws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index 77af4f6fe5be..de9304bc699c 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -11,14 +11,14 @@
 buildPythonPackage rec {
   pname = "pulumi-aws";
   # Version is independent of pulumi's.
-  version = "7.24.0";
+  version = "7.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-aws";
     tag = "v${version}";
-    hash = "sha256-PADClQ8ct9w0igKxQNoW4Act0n0vx1HiD7ysH4PwgFU=";
+    hash = "sha256-TAwRlBMtP/HnasaEb4Pl4LAzhwugbo/jKcZ4Z+cadJM=";
   };
 
   sourceRoot = "${src.name}/sdk/python";

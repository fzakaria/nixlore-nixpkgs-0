From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscurl: 0.44 -> 0.45
Date: Sat, 07 Nov 2026 06:59:11 +0000
Message-ID: <584312.patch.9176742d7c08@nixpkgs.nixlore.dev>
In-Reply-To: <584312@nixpkgs.nixlore.dev>
References: <584312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584312/commits/9176742d7c0881e4ceb9a75cdf76e48f3c6d3322
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscurl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscurl/package.nix b/pkgs/by-name/aw/awscurl/package.nix
index 353cc5b693b3..96491f88eb34 100644
--- a/pkgs/by-name/aw/awscurl/package.nix
+++ b/pkgs/by-name/aw/awscurl/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "awscurl";
-  version = "0.44";
+  version = "0.45";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "okigan";
     repo = "awscurl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XMPvAQ7O42HCdVHABe9GENNLIKrYzrpCdfh7dcym2Y8=";
+    hash = "sha256-hOFlARS6aWXgvwSGMw+Z6/Mpjy1xoC2Cbz054P9Qsfo=";
   };
 
   build-system = with python3Packages; [

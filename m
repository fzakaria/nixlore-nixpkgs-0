From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610201 -> 0.1.202610241
Date: Sat, 24 Oct 2026 11:26:00 +0000
Message-ID: <578292.patch.433c99d037f1@nixpkgs.nixlore.dev>
In-Reply-To: <578292@nixpkgs.nixlore.dev>
References: <578292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578292/commits/433c99d037f1c20402408a9ede01a95621803f92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610201...v0.1.202610241

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610241
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index c4a0c2f13b2f..1ee127fe5719 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610201";
+  version = "0.1.202610241";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-etsFfSug4jt4axYdBKK8/ruqJKvksF/W5h75xcJbviM=";
+    hash = "sha256-OcfDo9ydMPcjM8vkHsjPp1+BF1+akvimKXIwUnEZy1A=";
   };
 
   __darwinAllowLocalNetworking = true;

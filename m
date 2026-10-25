From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610241 -> 0.1.202610251
Date: Sun, 25 Oct 2026 08:46:26 +0000
Message-ID: <578683.patch.27c701932f7d@nixpkgs.nixlore.dev>
In-Reply-To: <578683@nixpkgs.nixlore.dev>
References: <578683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578683/commits/27c701932f7d98e9fb648ad88a450ee3b5c2d67d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610241...v0.1.202610251

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610251
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 1ee127fe5719..da2f0caebd08 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610241";
+  version = "0.1.202610251";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OcfDo9ydMPcjM8vkHsjPp1+BF1+akvimKXIwUnEZy1A=";
+    hash = "sha256-LIP5heH/i9QxFmFwH0XBwCen11pcn3Kz9zG6ov9Wf0k=";
   };
 
   __darwinAllowLocalNetworking = true;

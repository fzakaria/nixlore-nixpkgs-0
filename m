From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202602231 -> 0.1.202602241
Date: Tue, 24 Feb 2026 07:57:12 +0000
Message-ID: <493593.patch.007faaa22fae@nixpkgs.nixlore.dev>
In-Reply-To: <493593@nixpkgs.nixlore.dev>
References: <493593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493593/commits/007faaa22fae761c8a80d55de3c6bbc7ba4f4530
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602231...v0.1.202602241

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602241
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index affb10043e66..7cbd712f0911 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602231";
+  version = "0.1.202602241";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lfcDZ3+fLEWywQNUP98auYGOPCmFHDumsCqy+S8ERq0=";
+    hash = "sha256-iPKGnuyzPG9fRipdcJFWrWuen02f6xHr1NyUdBFyQiI=";
   };
 
   __darwinAllowLocalNetworking = true;

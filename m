From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610111 -> 0.1.202610121
Date: Mon, 12 Oct 2026 08:42:34 +0000
Message-ID: <573112.patch.d7a6c7cbde79@nixpkgs.nixlore.dev>
In-Reply-To: <573112@nixpkgs.nixlore.dev>
References: <573112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573112/commits/d7a6c7cbde79d2658aea8d79c66cfeb8bd5cdd5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610111...v0.1.202610121

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610121
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 5807aa3e334a..efdc308567dc 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610111";
+  version = "0.1.202610121";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RihrWdIJBURHdgSWjUEXysuA4JOza7z1gISvbnW7JDo=";
+    hash = "sha256-gnEBwF59Togpaow3mLO3U6nmCMuWQya3hIV4o+QrtAQ=";
   };
 
   __darwinAllowLocalNetworking = true;

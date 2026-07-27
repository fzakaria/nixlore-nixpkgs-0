From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202607261 -> 0.1.202607271
Date: Mon, 27 Jul 2026 21:19:20 +0000
Message-ID: <546438.patch.384d06481cec@nixpkgs.nixlore.dev>
In-Reply-To: <546438@nixpkgs.nixlore.dev>
References: <546438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546438/commits/384d06481cec31869d2ce7b9641b000b4e324e40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202607261...v0.1.202607271

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202607271
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index f34d7b3c3011..7e0b7b15a74b 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202607261";
+  version = "0.1.202607271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ouw1P7W/j17iqNftwlnlxmHAr0d6Dfea8rehGv3FeJs=";
+    hash = "sha256-ro9CwvLa6+4bXODd7F4Ca7T9pFr9lUY930aKNVsDKic=";
   };
 
   __darwinAllowLocalNetworking = true;

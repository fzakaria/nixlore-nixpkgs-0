From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202512151 -> 0.1.202512161
Date: Tue, 16 Dec 2025 09:13:19 +0000
Message-ID: <471297.patch.ba73da29a298@nixpkgs.nixlore.dev>
In-Reply-To: <471297@nixpkgs.nixlore.dev>
References: <471297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471297/commits/ba73da29a298403217067342c0247bf545880702
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512151...v0.1.202512161

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512161
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index adbe47428664..4b75bc47a760 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512151";
+  version = "0.1.202512161";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-obo2qxRHVijBDV4JHpjDv+PKRPB/7LonOABUrrEXifw=";
+    hash = "sha256-i8eNsCX56h0PrJm3Qd4TzSPAVoK5Un0W5AH2eMOXH68=";
   };
 
   __darwinAllowLocalNetworking = true;

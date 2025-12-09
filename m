From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202512081 -> 0.1.202512091
Date: Tue, 09 Dec 2025 09:02:19 +0000
Message-ID: <469236.patch.9138a3454180@nixpkgs.nixlore.dev>
In-Reply-To: <469236@nixpkgs.nixlore.dev>
References: <469236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469236/commits/9138a3454180cb4a114aeb69cdfdbcdc823ee29f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512081...v0.1.202512091

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512091
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 62ce418cfd06..f991b776c43c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512081";
+  version = "0.1.202512091";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-1zMFtV1s+JiBUWeSIcDSetliCp8XUCD3IkqvQIeHvUU=";
+    hash = "sha256-y6DlcmPRC/yG++ejpbzVCOgPmj53pKwEWilxdep6x7Q=";
   };
 
   __darwinAllowLocalNetworking = true;

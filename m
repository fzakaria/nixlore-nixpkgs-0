From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202608091 -> 0.1.202608101
Date: Mon, 10 Aug 2026 07:14:56 +0000
Message-ID: <551025.patch.bf99861276e8@nixpkgs.nixlore.dev>
In-Reply-To: <551025@nixpkgs.nixlore.dev>
References: <551025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551025/commits/bf99861276e81fef588d3707f8382c80294d23d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608091...v0.1.202608101

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 03fbec7f67ca..f62b82ab1292 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608091";
+  version = "0.1.202608101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1waDF/1JJDVhmNDpLJxuNVDiw+5PIdtud/M/Qo7hBBQ=";
+    hash = "sha256-vTKY+x9g5NscQFxqlMX3/aI9ZU9cneoA8zSGU0/V4Yk=";
   };
 
   __darwinAllowLocalNetworking = true;

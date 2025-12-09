From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202512071 -> 0.1.202512081
Date: Tue, 09 Dec 2025 09:02:18 +0000
Message-ID: <469236.patch.e1f99dd0cca0@nixpkgs.nixlore.dev>
In-Reply-To: <469236@nixpkgs.nixlore.dev>
References: <469236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469236/commits/e1f99dd0cca0961be9d277ebe7388708a0a1b72c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512071...v0.1.202512081

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512081
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index f4db27626d04..62ce418cfd06 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512071";
+  version = "0.1.202512081";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-gP8Dar9tFolccIsC5xs0wI8T3licZzikdqvhtw/eQ+U=";
+    hash = "sha256-1zMFtV1s+JiBUWeSIcDSetliCp8XUCD3IkqvQIeHvUU=";
   };
 
   __darwinAllowLocalNetworking = true;

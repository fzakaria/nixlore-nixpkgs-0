From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tencentcloud-sdk-python: 3.1.142 -> 3.1.143
Date: Thu, 30 Jul 2026 16:17:54 +0000
Message-ID: <547445.patch.fc0c8316bffb@nixpkgs.nixlore.dev>
In-Reply-To: <547445@nixpkgs.nixlore.dev>
References: <547445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547445/commits/fc0c8316bffb94d5e7864e03288227107982a9d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.142...3.1.143

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.143/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index e6b91fcbcb02..8a3aaad89e6b 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.142";
+  version = "3.1.143";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-4TRWR5Jggm4Hn0bZFP2wvhWQZLmGWdSmwZTuKh8LQzg=";
+    hash = "sha256-NusELh6T1eYIEBtd08pwjJZ5w2grF8T1wwlqLZ+zFXw=";
   };
 
   build-system = [ setuptools ];

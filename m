From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tencentcloud-sdk-python: 3.1.151 -> 3.1.152
Date: Mon, 10 Aug 2026 08:47:51 +0000
Message-ID: <551054.patch.af726863b081@nixpkgs.nixlore.dev>
In-Reply-To: <551054@nixpkgs.nixlore.dev>
References: <551054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551054/commits/af726863b0810b839327831fc86bce6566bb75ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.151...3.1.152

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.152/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index cd4876f5a640..f684c8524913 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.151";
+  version = "3.1.152";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-EPwHnj7iVrHjXnORxufQ78CGaXVlobzzJ+NU73+Vrks=";
+    hash = "sha256-QxkKyNYY0/1tEaGqfFPWikly5ZpX+Mz9ysA9IdTZlnw=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.152 -> 3.1.153
Date: Mon, 10 Aug 2026 08:47:52 +0000
Message-ID: <551054.patch.b86b6d9a3c2d@nixpkgs.nixlore.dev>
In-Reply-To: <551054@nixpkgs.nixlore.dev>
References: <551054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551054/commits/b86b6d9a3c2d591369d681730172b8e80641900e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.152...3.1.153

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.153/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index f684c8524913..c85a57e21a2c 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.152";
+  version = "3.1.153";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-QxkKyNYY0/1tEaGqfFPWikly5ZpX+Mz9ysA9IdTZlnw=";
+    hash = "sha256-HHmUS8nTkmBdaWcoWIsMGWPf+HjTJiW+sd7wqHK00Vk=";
   };
 
   build-system = [ setuptools ];

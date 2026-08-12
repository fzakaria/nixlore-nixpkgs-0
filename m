From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tencentcloud-sdk-python: 3.1.153 -> 3.1.154
Date: Wed, 12 Aug 2026 10:34:12 +0000
Message-ID: <551814.patch.bce140c16e01@nixpkgs.nixlore.dev>
In-Reply-To: <551814@nixpkgs.nixlore.dev>
References: <551814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551814/commits/bce140c16e01256eacb14214ad8ae1753cc4fc79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.153...3.1.154

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.154/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index c85a57e21a2c..7e94b9d9d44c 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.153";
+  version = "3.1.154";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-HHmUS8nTkmBdaWcoWIsMGWPf+HjTJiW+sd7wqHK00Vk=";
+    hash = "sha256-e6VJ05xoYQleTALevAoirYSHOqKEU56rsdpgd7Kq8/4=";
   };
 
   build-system = [ setuptools ];

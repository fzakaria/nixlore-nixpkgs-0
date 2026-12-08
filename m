From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.222 -> 3.1.223
Date: Tue, 08 Dec 2026 07:51:15 +0000
Message-ID: <599106.patch.93a47a2e9a20@nixpkgs.nixlore.dev>
In-Reply-To: <599106@nixpkgs.nixlore.dev>
References: <599106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599106/commits/93a47a2e9a20e40aee3c9976f01ea0ff2f0b0626
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.222...3.1.223

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.223/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 6e3ef998f426..ba55d9a7bdc1 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.222";
+  version = "3.1.223";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-GGiLC4lJmb/jYG7wgMHD/TTet7cBa0iNu7UDQTIAKBk=";
+    hash = "sha256-p40MOEqPnCSZLqE0k20BOVLUnJyS7n7R0NQjAZ+snX0=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.0.1484 -> 3.0.1485
Date: Tue, 11 Nov 2025 07:34:59 +0000
Message-ID: <460594.patch.736d76ad9632@nixpkgs.nixlore.dev>
In-Reply-To: <460594@nixpkgs.nixlore.dev>
References: <460594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460594/commits/736d76ad9632bc518b0dfa2099aefe84e234d9db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.0.1484...3.0.1485

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1485/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index cb0a9cd40ebc..64c57cab6e1a 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1484";
+  version = "3.0.1485";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-nAfQTg4sufpyKAH37/TaUzklvIY5UPTLKf0t3chUAcI=";
+    hash = "sha256-zRD1VYf4fkuUgjC8RDlSeHJDW4vDEUANwcCPcNYMe6o=";
   };
 
   build-system = [ setuptools ];

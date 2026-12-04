From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-credssp: 2.0.0 -> 2.1.0
Date: Fri, 04 Dec 2026 16:26:01 +0000
Message-ID: <597554.patch.e570e9d2f99f@nixpkgs.nixlore.dev>
In-Reply-To: <597554@nixpkgs.nixlore.dev>
References: <597554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597554/commits/e570e9d2f99fa657a19322975b37d24773fdb6b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jborean93/requests-credssp/compare/v2.0.0...v2.1.0
---
 pkgs/development/python-modules/requests-credssp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-credssp/default.nix b/pkgs/development/python-modules/requests-credssp/default.nix
index 8b9e9304d639..3a0c3aa26db1 100644
--- a/pkgs/development/python-modules/requests-credssp/default.nix
+++ b/pkgs/development/python-modules/requests-credssp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "requests-credssp";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "requests-credssp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HHLEmQ+mNjMjpR6J+emrKFM+2PiYq32o7Gnoo0gUrNA=";
+    hash = "sha256-d+CUX1f6FZmx9mrPDdR84R2EsoCdiklAVoMBHZdr40A=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tagoio-sdk: 5.1.9 -> 5.1.10
Date: Wed, 02 Dec 2026 08:47:46 +0000
Message-ID: <596500.patch.2fa768b8a478@nixpkgs.nixlore.dev>
In-Reply-To: <596500@nixpkgs.nixlore.dev>
References: <596500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596500/commits/2fa768b8a478f85a65e3241366176282ad839e75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tago-io/sdk-python/compare/v5.1.9...v5.1.10

Changelog: https://github.com/tago-io/sdk-python/releases/tag/v5.1.10
---
 pkgs/development/python-modules/tagoio-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tagoio-sdk/default.nix b/pkgs/development/python-modules/tagoio-sdk/default.nix
index 15a56960e626..05d2405f8793 100644
--- a/pkgs/development/python-modules/tagoio-sdk/default.nix
+++ b/pkgs/development/python-modules/tagoio-sdk/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tagoio-sdk";
-  version = "5.1.9";
+  version = "5.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tago-io";
     repo = "sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iU1NtZSCRNUeyz4gevmc2J8e/bdVdd96Vv/YivIBi70=";
+    hash = "sha256-/80QTLi4emHL/t+kkPVJ0fuMxrTBMl+tdctNeuC7PYw=";
   };
 
   pythonRelaxDeps = [ "requests" ];

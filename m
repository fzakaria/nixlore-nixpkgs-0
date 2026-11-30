From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebtransport: 0.22.1 -> 0.23.0
Date: Mon, 30 Nov 2026 10:00:53 +0000
Message-ID: <595489.patch.79884e7ba97e@nixpkgs.nixlore.dev>
In-Reply-To: <595489@nixpkgs.nixlore.dev>
References: <595489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595489/commits/79884e7ba97e1471accce493176e394d35e3ac47
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wtransport/pywebtransport/compare/v0.22.1...v0.23.0

Changelog: https://github.com/wtransport/pywebtransport/blob/refs/tags/v0.23.0/CHANGELOG.md
---
 pkgs/development/python-modules/pywebtransport/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywebtransport/default.nix b/pkgs/development/python-modules/pywebtransport/default.nix
index d2cc92dd08b2..fea0b982bdf3 100644
--- a/pkgs/development/python-modules/pywebtransport/default.nix
+++ b/pkgs/development/python-modules/pywebtransport/default.nix
@@ -14,20 +14,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pywebtransport";
-  version = "0.22.1";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtransport";
     repo = "pywebtransport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IdN0g/G6lwlJK89aHxz0+UmPPXWZLqKqg6u/ZmKulTc=";
+    hash = "sha256-4eGJPfxZ6+T4btyA1AR3XgKKnq5jrOQSG8X4p3Eg1Jk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
     cargoRoot = "crates";
-    hash = "sha256-CpL2evzogq1OtoGMFoVZqi+7qDB2HBkfWcOxR4x21Yc=";
+    hash = "sha256-678SvxdutMByi01NUXaCS783njchEP2UWgvqqSgk8nA=";
   };
 
   build-system = with rustPlatform; [

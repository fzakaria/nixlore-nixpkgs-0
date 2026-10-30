From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocsv: 1.4.1 -> 1.4.2
Date: Fri, 30 Oct 2026 11:13:25 +0000
Message-ID: <580928.patch.c611d48806cf@nixpkgs.nixlore.dev>
In-Reply-To: <580928@nixpkgs.nixlore.dev>
References: <580928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580928/commits/c611d48806cf9e6d7c48f4e5010956015e48fc01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MKuranowski/aiocsv/compare/v1.4.1...v1.4.2

Changelog: https://github.com/MKuranowski/aiocsv/releases/tag/v1.4.2
---
 pkgs/development/python-modules/aiocsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiocsv/default.nix b/pkgs/development/python-modules/aiocsv/default.nix
index 733d9489835b..6273c5589df3 100644
--- a/pkgs/development/python-modules/aiocsv/default.nix
+++ b/pkgs/development/python-modules/aiocsv/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocsv";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MKuranowski";
     repo = "aiocsv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WENNtQKvpUuoYai6r8nTRamwCOloVA42YoAA3JGK9B8=";
+    hash = "sha256-WSEVmrMSc0QD4BkEtGblxCPV7SZRk31UcSoM+XAl1DM=";
   };
 
   build-system = [

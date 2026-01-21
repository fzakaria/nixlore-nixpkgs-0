From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.tatsu-lts: 5.13.1 -> 5.16.0
Date: Wed, 21 Jan 2026 17:42:18 +0000
Message-ID: <482364.patch.b0d77f551503@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/b0d77f551503853287ef431750d5b346abc3ada7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dnicolodi/TatSu-LTS/releases/tag/v5.16.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/tatsu-lts/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tatsu-lts/default.nix b/pkgs/development/python-modules/tatsu-lts/default.nix
index 48c95206cb46..8078637bf659 100644
--- a/pkgs/development/python-modules/tatsu-lts/default.nix
+++ b/pkgs/development/python-modules/tatsu-lts/default.nix
@@ -5,22 +5,22 @@
   fetchFromGitHub,
   pytestCheckHook,
   regex,
-  setuptools,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "tatsu-lts";
-  version = "5.13.1";
+  version = "5.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dnicolodi";
     repo = "TatSu-LTS";
     tag = "v${version}-LTS";
-    hash = "sha256-cfGAWZDAnoD3ddhVIkOHyiv7gUDgnAWu1ZBvDEiQ2AQ=";
+    hash = "sha256-2mMIFJ9baN6hmx2HPR3kKZHuhAWC30sTIIaRRuTc1Gg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     colorama

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.23.1 -> 0.25.0
Date: Tue, 01 Dec 2026 07:59:28 +0000
Message-ID: <596000.patch.384734863efb@nixpkgs.nixlore.dev>
In-Reply-To: <596000@nixpkgs.nixlore.dev>
References: <596000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596000/commits/384734863efbd409935ca5f5633d3707c303484e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tronikos/opower/compare/v0.23.1...v0.25.0

Changelog: https://github.com/tronikos/opower/releases/tag/v0.25.0
---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 102169e82009..9027112cbef1 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.23.1";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4ziPs2ewGuYBG1NQfCY7B9n666TWJB/zyfSResnn56E=";
+    hash = "sha256-YHNgRnXw8K+ruiIEnrB5KnX1KZrM+NX25Yzk3ctfRS0=";
   };
 
   build-system = [ setuptools ];

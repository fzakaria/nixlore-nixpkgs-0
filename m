From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaup-rs: 0.4.32 -> 0.4.33
Date: Wed, 02 Dec 2026 08:47:57 +0000
Message-ID: <596501.patch.47ad841048e4@nixpkgs.nixlore.dev>
In-Reply-To: <596501@nixpkgs.nixlore.dev>
References: <596501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596501/commits/47ad841048e42ed3b277aa15364a65fda1b80619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/faup-rs/compare/pyfaup-rs-v0.4.32...pyfaup-rs-v0.4.33

Changelog: https://github.com/ail-project/faup-rs/releases/tag/pyfaup-rs-pyfaup-rs-v0.4.33
---
 pkgs/development/python-modules/pyfaup-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaup-rs/default.nix b/pkgs/development/python-modules/pyfaup-rs/default.nix
index 7d4a2e6a173d..c5648ba6a37f 100644
--- a/pkgs/development/python-modules/pyfaup-rs/default.nix
+++ b/pkgs/development/python-modules/pyfaup-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaup-rs";
-  version = "0.4.32";
+  version = "0.4.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "faup-rs";
     tag = "pyfaup-rs-v${finalAttrs.version}";
-    hash = "sha256-SUuyekDYfNnyiXeg2OXlBjJtLdyHhAYppvWfgieo2Es=";
+    hash = "sha256-w/HDAtWhjDadr4SUIizkLy2TG8kxvEnAxVEjYTZ5wRk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-AI7HHBDeaoH/ArkuimcOjSc1SttYiblptPel8Yu1Yyo=";
+    hash = "sha256-fKYFvsHSLcfHi54pjtTjd0Tybq9iXrzJkczIRW2vCt4=";
   };
 
   buildAndTestSubdir = "python";

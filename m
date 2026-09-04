From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.42.0 -> 2.43.0
Date: Fri, 04 Sep 2026 23:33:33 +0000
Message-ID: <560038.patch.f26106027740@nixpkgs.nixlore.dev>
In-Reply-To: <560038@nixpkgs.nixlore.dev>
References: <560038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560038/commits/f2610602774082b2747395bd6a71e6b1af9277e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/v2.42.0...v2.43.0

Changelog: https://github.com/resend/resend-python/releases/tag/v2.43.0
---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index d9f178462a88..735554c103e2 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.42.0";
+  version = "2.43.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0h8amX5I12idoc4K50V5/97jfvw9jnGXS+phTNNgPu4=";
+    hash = "sha256-lKazPBB3Au6exBPIHWinCP03F8IoPWLSe6gKTU+YRZI=";
   };
 
   build-system = [ setuptools ];

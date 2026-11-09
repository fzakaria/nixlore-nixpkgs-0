From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfaup-rs: 0.4.28 -> 0.4.30
Date: Mon, 09 Nov 2026 09:27:23 +0000
Message-ID: <585326.patch.cb9fe22d8520@nixpkgs.nixlore.dev>
In-Reply-To: <585326@nixpkgs.nixlore.dev>
References: <585326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585326/commits/cb9fe22d8520f1dfbf815f2a5ff836e80377b018
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/faup-rs/compare/pyfaup-rs-v0.4.28...pyfaup-rs-v0.4.30

Changelog: https://github.com/ail-project/faup-rs/releases/tag/pyfaup-rs-pyfaup-rs-v0.4.30
---
 pkgs/development/python-modules/pyfaup-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaup-rs/default.nix b/pkgs/development/python-modules/pyfaup-rs/default.nix
index 384d68728d51..2a9c7f63ab8b 100644
--- a/pkgs/development/python-modules/pyfaup-rs/default.nix
+++ b/pkgs/development/python-modules/pyfaup-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfaup-rs";
-  version = "0.4.28";
+  version = "0.4.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "faup-rs";
     tag = "pyfaup-rs-v${finalAttrs.version}";
-    hash = "sha256-vW29onGzR1VTNwJ1UEWYfMa2C55MInsdOin42F8Eivg=";
+    hash = "sha256-Qh6wGUyebgjeRt8ioFlYPBZpG7zsBF3v1r8zc4DDknQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-1hvfh3yJioqV18USoxq04G+fjl+XQ6WgQcRIndiNH30=";
+    hash = "sha256-Ners/8HcZSASCM4CydEjYV7wyk6TI8c8pghOm/KDpvc=";
   };
 
   buildAndTestSubdir = "python";

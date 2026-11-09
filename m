From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptg: 0.6.0 -> 0.6.1
Date: Mon, 09 Nov 2026 02:27:49 +0000
Message-ID: <585229.patch.155b77dbad88@nixpkgs.nixlore.dev>
In-Reply-To: <585229@nixpkgs.nixlore.dev>
References: <585229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585229/commits/155b77dbad88b126c304a2492682de196a8e0829
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cher-nov/cryptg/compare/v0.6.0...v0.6.1
---
 pkgs/development/python-modules/cryptg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cryptg/default.nix b/pkgs/development/python-modules/cryptg/default.nix
index 1b0cb83f026d..2eaede4434ab 100644
--- a/pkgs/development/python-modules/cryptg/default.nix
+++ b/pkgs/development/python-modules/cryptg/default.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "cryptg";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cher-nov";
     repo = "cryptg";
     rev = "v${version}";
-    hash = "sha256-3vdZGtr4NTtba42jqklhEEMWqHgEct/0Rw0Krllgcn4=";
+    hash = "sha256-xWhmlhi4geDH1uDz1mHWq0YayeCtxkrdVfejdloOFKs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-dnSxRHpjUIXgWScZS18ImxMOfhyq1iC2QPFs1h4l1AQ=";
+    hash = "sha256-T0UhbXVUFPlK6Bqfd+17iIrxXi13d1owMCkIoAz9P90=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrail: 0.6.1 -> 0.7.0
Date: Wed, 02 Dec 2026 14:49:59 +0000
Message-ID: <596654.patch.c7c215af6da9@nixpkgs.nixlore.dev>
In-Reply-To: <596654@nixpkgs.nixlore.dev>
References: <596654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596654/commits/c7c215af6da930bd14d632ca570ae22ec65ef291
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrail/default.nix b/pkgs/development/python-modules/pyrail/default.nix
index 360e8cd43004..de1a8a721e25 100644
--- a/pkgs/development/python-modules/pyrail/default.nix
+++ b/pkgs/development/python-modules/pyrail/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyrail";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tjorim";
     repo = "pyrail";
     tag = "v${version}";
-    hash = "sha256-nQmlZn+F4JzZZf3xmdlwh5vDvhbnw9iTa5BGAJyl7t4=";
+    hash = "sha256-De7Mcv4z2l4fseW8R2yncXegaQ7+c/07SFKixVAXICE=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyreqwest: 0.15.2 -> 0.16.0
Date: Tue, 01 Dec 2026 18:56:13 +0000
Message-ID: <596220.patch.f5be1934f6e6@nixpkgs.nixlore.dev>
In-Reply-To: <596220@nixpkgs.nixlore.dev>
References: <596220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596220/commits/f5be1934f6e624f5ba98fc34a524130a7ebed200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyreqwest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
index c332634976f4..dcc1d550518a 100644
--- a/pkgs/development/python-modules/pyreqwest/default.nix
+++ b/pkgs/development/python-modules/pyreqwest/default.nix
@@ -23,19 +23,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyreqwest";
-  version = "0.15.2";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarkusSintonen";
     repo = "pyreqwest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LCwSk98uSd70u0eC2LxcYTmV6ZrZ89iZXIhp2jThPXk=";
+    hash = "sha256-1r+4ndq5da/wdQmwaJ7Tsp38BipjBaNJAvr94ze6FjE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-c0unlzTP4/9b10V+0pPHgx6MM/4KKoFxBgR9iFIYWjg=";
+    hash = "sha256-kFgIQSBj6Z6d8KTZsH6mIa33xexn0YYx3ijTy3IqnNE=";
   };
 
   build-system = [

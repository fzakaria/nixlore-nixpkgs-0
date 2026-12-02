From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arc4: 0.5.0 -> 0.6.0
Date: Wed, 02 Dec 2026 08:48:19 +0000
Message-ID: <596503.patch.6fca1c0b02e1@nixpkgs.nixlore.dev>
In-Reply-To: <596503@nixpkgs.nixlore.dev>
References: <596503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596503/commits/6fca1c0b02e148495067075e247fbb4d81612422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/manicmaniac/arc4/compare/0.5.0...0.6.0
---
 pkgs/development/python-modules/arc4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arc4/default.nix b/pkgs/development/python-modules/arc4/default.nix
index 2f50d18d0100..25d5aedeb4bd 100644
--- a/pkgs/development/python-modules/arc4/default.nix
+++ b/pkgs/development/python-modules/arc4/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arc4";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "manicmaniac";
     repo = "arc4";
     tag = finalAttrs.version;
-    hash = "sha256-kEgyZQmVdOmD/KkmEKxgZb9Hj0jGJswCJI7Np5TI1K4=";
+    hash = "sha256-ynbJFkH/oRQqd0LMLC2b7MpkG8oSoE6gXoK8V+iM1r8=";
   };
 
   build-system = [ setuptools ];

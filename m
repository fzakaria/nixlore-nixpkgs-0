From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.authlib: 1.8.0 -> 1.9.1
Date: Fri, 23 Oct 2026 17:37:47 +0000
Message-ID: <577964.patch.570542a06450@nixpkgs.nixlore.dev>
In-Reply-To: <577964@nixpkgs.nixlore.dev>
References: <577964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577964/commits/570542a064504df950041cc997465bdd12f1eb08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tracker.security.nixos.org/issues/NIXPKGS-2026-3145
(cherry picked from commit ea47d3a7d2d83caf4a22663d0e911319ac88aa16)
---
 pkgs/development/python-modules/authlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index 844681d51ddc..470a782b3762 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "authlib";
-  version = "1.8.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "authlib";
     repo = "authlib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/RfE5RKzQnZRe+V3ZTBu+890tV1Ybcd8SnazKMG0jQc=";
+    hash = "sha256-8n08XIR8+okoF6AEEMxYrKnfbXJCCNuRvfPR/RisRls=";
   };
 
   build-system = [ setuptools ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.service-identity: 24.2.0 -> 26.1.0
Date: Wed, 10 Jun 2026 18:31:26 +0000
Message-ID: <530464.patch.92bf6b82beea@nixpkgs.nixlore.dev>
In-Reply-To: <530464@nixpkgs.nixlore.dev>
References: <530464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530464/commits/92bf6b82beea8d16d3236c23d242d1ed26dc6742
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/service-identity/compare/24.2.0...26.1.0

Changelog: https://github.com/pyca/service-identity/releases/tag/26.1.0
---
 pkgs/development/python-modules/service-identity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/service-identity/default.nix b/pkgs/development/python-modules/service-identity/default.nix
index eb64e0455d16..64309650ecdd 100644
--- a/pkgs/development/python-modules/service-identity/default.nix
+++ b/pkgs/development/python-modules/service-identity/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "service-identity";
-  version = "24.2.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "service-identity";
     tag = finalAttrs.version;
-    hash = "sha256-onxCUWqGVeenLqB5lpUpj3jjxTM61ogXCQOGnDnClT4=";
+    hash = "sha256-ujH0RdsdvbNbQVhlRfLnKSj3LbLE4RVwlaEsMNZmuLA=";
   };
 
   nativeBuildInputs = [

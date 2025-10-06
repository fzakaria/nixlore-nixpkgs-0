From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ulid-transform: 1.4.0 -> 1.5.2
Date: Mon, 06 Oct 2025 14:47:42 +0000
Message-ID: <449157.patch.885069a7616b@nixpkgs.nixlore.dev>
In-Reply-To: <449157@nixpkgs.nixlore.dev>
References: <449157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449157/commits/885069a7616b1d56f44cd5518fc99eb4fee00803
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/ulid-transform/compare/v1.4.0...v1.5.2

Changelog: https://github.com/bdraco/ulid-transform/blob/v1.5.2/CHANGELOG.md
---
 pkgs/development/python-modules/ulid-transform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index f69a6391c7fc..b6a1dff3cacb 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "1.4.0";
+  version = "1.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "ulid-transform";
     tag = "v${version}";
-    hash = "sha256-qGqqb1V5wVKQK4/K2t8j/Vm52iS2EybEleCT3nLCJzc=";
+    hash = "sha256-S9+vP0frNvA4wWZMyLPYq6L/5PmLcyFNdN8NY+IrlzQ=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fhirpy: 2.3.2 -> 2.3.3
Date: Tue, 01 Dec 2026 03:27:45 +0000
Message-ID: <595926.patch.edd50b63e116@nixpkgs.nixlore.dev>
In-Reply-To: <595926@nixpkgs.nixlore.dev>
References: <595926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595926/commits/edd50b63e1164714fa6099c2c4b4086217452a73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fhirpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fhirpy/default.nix b/pkgs/development/python-modules/fhirpy/default.nix
index e7ab554dd7eb..75c4a413e65f 100644
--- a/pkgs/development/python-modules/fhirpy/default.nix
+++ b/pkgs/development/python-modules/fhirpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fhirpy";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beda-software";
     repo = "fhir-py";
     tag = "v${version}";
-    hash = "sha256-/t2+SDUKKQpCpub9ThHen7YbKEPZQ6c1gTDR99PF5h0=";
+    hash = "sha256-9ih7tBcMhEgDPdT3q4TU9djqfvRYm7Vc3onYBtSZWTY=";
   };
 
   build-system = [ flit-core ];

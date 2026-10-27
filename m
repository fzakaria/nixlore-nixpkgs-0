From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fhirpy: 2.3.1 -> 2.3.2
Date: Tue, 27 Oct 2026 18:14:23 +0000
Message-ID: <579742.patch.277f8c5123c2@nixpkgs.nixlore.dev>
In-Reply-To: <579742@nixpkgs.nixlore.dev>
References: <579742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579742/commits/277f8c5123c2406953605308c9486220e3e81068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fhirpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fhirpy/default.nix b/pkgs/development/python-modules/fhirpy/default.nix
index af65b9a08553..e7ab554dd7eb 100644
--- a/pkgs/development/python-modules/fhirpy/default.nix
+++ b/pkgs/development/python-modules/fhirpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fhirpy";
-  version = "2.3.1";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beda-software";
     repo = "fhir-py";
     tag = "v${version}";
-    hash = "sha256-thPUxsK0Nnvk4WGWQ4QuBmBrggL95G4G9Izx0oY8X8c=";
+    hash = "sha256-/t2+SDUKKQpCpub9ThHen7YbKEPZQ6c1gTDR99PF5h0=";
   };
 
   build-system = [ flit-core ];

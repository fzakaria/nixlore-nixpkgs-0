From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fhirpy: 2.2.0 -> 2.3.1
Date: Thu, 15 Oct 2026 14:10:37 +0000
Message-ID: <574472.patch.bc5e5b3c267c@nixpkgs.nixlore.dev>
In-Reply-To: <574472@nixpkgs.nixlore.dev>
References: <574472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574472/commits/bc5e5b3c267cba4f68a6d636abb8d1d794ac1fa9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fhirpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fhirpy/default.nix b/pkgs/development/python-modules/fhirpy/default.nix
index c3737a5fa2b8..af65b9a08553 100644
--- a/pkgs/development/python-modules/fhirpy/default.nix
+++ b/pkgs/development/python-modules/fhirpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "fhirpy";
-  version = "2.2.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beda-software";
     repo = "fhir-py";
     tag = "v${version}";
-    hash = "sha256-C6ttVEYsnOzA4PFtq0wHfXrGSvpXOj0/oTuVDtx19qc=";
+    hash = "sha256-thPUxsK0Nnvk4WGWQ4QuBmBrggL95G4G9Izx0oY8X8c=";
   };
 
   build-system = [ flit-core ];

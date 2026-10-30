From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.osc-placement: 4.8.0 -> 4.9.1
Date: Fri, 30 Oct 2026 11:21:21 +0000
Message-ID: <580938.patch.743564a0ce2b@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/743564a0ce2be45a8be66824d1132d830b239551
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/osc-placement/compare/4.8.0...4.9.1
---
 pkgs/development/python-modules/osc-placement/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osc-placement/default.nix b/pkgs/development/python-modules/osc-placement/default.nix
index 3f67a14f6b96..c2b4db0fb601 100644
--- a/pkgs/development/python-modules/osc-placement/default.nix
+++ b/pkgs/development/python-modules/osc-placement/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "osc-placement";
-  version = "4.8.0";
+  version = "4.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "osc-placement";
     tag = finalAttrs.version;
-    hash = "sha256-txxLtg3fDrkPqU0k/PlwvpJJBzVLtJXz82mhPWo+rKc=";
+    hash = "sha256-rSabqfpLkNd/h3TepX5W5Sf0+RnVJri1VUiG6HzVkHE=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)

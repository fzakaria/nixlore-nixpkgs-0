From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] python3Packages.python-troveclient: 8.10.0 -> 8.11.0
Date: Fri, 30 Oct 2026 11:21:34 +0000
Message-ID: <580938.patch.62b44923051e@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/62b44923051e46a73f74b2a8513749afcdfc85ed
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-troveclient/compare/8.10.0...8.11.0
---
 .../development/python-modules/python-troveclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-troveclient/default.nix b/pkgs/development/python-modules/python-troveclient/default.nix
index 49de2937ab14..2110e09fec54 100644
--- a/pkgs/development/python-modules/python-troveclient/default.nix
+++ b/pkgs/development/python-modules/python-troveclient/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-troveclient";
-  version = "8.10.0";
+  version = "8.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-troveclient";
     tag = finalAttrs.version;
-    hash = "sha256-ayNRhT337eG6NJM2ugAqiH6st+2s4gySIeNQ4jJb8nU=";
+    hash = "sha256-myvuNPxizql6q2FMGo2n1tp0jlzsdxQYx4k3vMZ1Im8=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)

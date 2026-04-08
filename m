From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lupa: 2.6 -> 2.7
Date: Wed, 08 Apr 2026 10:44:48 +0000
Message-ID: <507851.patch.9935801fb0e5@nixpkgs.nixlore.dev>
In-Reply-To: <507851@nixpkgs.nixlore.dev>
References: <507851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507851/commits/9935801fb0e5dfea1139a04829e0bf96295610da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/scoder/lupa/blob/lupa-2.7/CHANGES.rst
---
 pkgs/development/python-modules/lupa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
index 5c392c494642..95040a53ff96 100644
--- a/pkgs/development/python-modules/lupa/default.nix
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "lupa";
-  version = "2.6";
+  version = "2.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mncKbolXa+NEdmjXztMSzW/UHTwTwkYsncLCq1cORdk=";
+    hash = "sha256-c6ZM5dyM2Vt1ozDBUT5G4JjUD87tP+pRbAn2WV6t6Ik=";
   };
 
   build-system = [

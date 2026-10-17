From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safe-pysha3: 1.0.5 -> 1.0.7
Date: Sat, 17 Oct 2026 19:23:30 +0000
Message-ID: <575371.patch.4e918d8158f8@nixpkgs.nixlore.dev>
In-Reply-To: <575371@nixpkgs.nixlore.dev>
References: <575371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575371/commits/4e918d8158f8e0ed04c0d1d8cbc04b46107e5014
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safe-pysha3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
index a27c42a524e6..8f9ffc0cbfca 100644
--- a/pkgs/development/python-modules/safe-pysha3/default.nix
+++ b/pkgs/development/python-modules/safe-pysha3/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "safe-pysha3";
-  version = "1.0.5";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safe_pysha3";
     inherit version;
-    hash = "sha256-iM6q1q9La97NL1SzGtDl5eIQ1PXsq7G9H9NTmtYbe/E=";
+    hash = "sha256-CsNAb743w8lh77RG8RferzBJQR0pim5XPMS66XMuGaE=";
   };
 
   build-system = [
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = {
     changelog = "https://github.com/5afe/pysha3/releases/tag/v${version}";
-    description = "SHA-3 (Keccak) for Python 3.9 - 3.13";
+    description = "SHA-3 (Keccak) for Python 3.10 - 3.15";
     homepage = "https://github.com/5afe/pysha3";
     license = lib.licenses.psfl;
     maintainers = with lib.maintainers; [ wegank ];

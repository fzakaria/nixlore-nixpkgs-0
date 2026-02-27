From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lap: 0.5.12 -> 0.5.13
Date: Fri, 27 Feb 2026 09:04:22 +0000
Message-ID: <494648.patch.f9604d09d0f9@nixpkgs.nixlore.dev>
In-Reply-To: <494648@nixpkgs.nixlore.dev>
References: <494648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494648/commits/f9604d09d0f969ea76ca8a500ceafd8422c2155a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lap/default.nix b/pkgs/development/python-modules/lap/default.nix
index 6e52089a9a12..127685b1c41c 100644
--- a/pkgs/development/python-modules/lap/default.nix
+++ b/pkgs/development/python-modules/lap/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "lap";
-  version = "0.5.12";
+  version = "0.5.13";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VwtBTqeubAS9SdDsjNrB3FY0c3dVeE1E43+fZourRP0=";
+    hash = "sha256-nv9xaePKRSmVrwSTzCDTVFLEv9BhIsNsBkVxGf+9QRs=";
   };
 
   build-system = [ setuptools ];

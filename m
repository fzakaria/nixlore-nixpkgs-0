From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvmomi: 9.1.0.0 -> 9.1.2.0
Date: Mon, 30 Nov 2026 23:16:36 +0000
Message-ID: <595846.patch.8a616d8cb529@nixpkgs.nixlore.dev>
In-Reply-To: <595846@nixpkgs.nixlore.dev>
References: <595846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595846/commits/8a616d8cb5293a98641d5c104658e79993e42e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvmomi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvmomi/default.nix b/pkgs/development/python-modules/pyvmomi/default.nix
index ff3c49c90ee7..6954532da589 100644
--- a/pkgs/development/python-modules/pyvmomi/default.nix
+++ b/pkgs/development/python-modules/pyvmomi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pyvmomi";
-  version = "9.1.0.0";
+  version = "9.1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "pyvmomi";
     tag = "v${version}";
-    hash = "sha256-r7knotP4vRX7LA3dsdUoCjzj6Z3TjMLEBs7BnRWSl0A=";
+    hash = "sha256-DLo5f1+ybyt08UtIbals4DkALx3/jnPCHeYlRGamAz8=";
   };
 
   build-system = [ setuptools ];

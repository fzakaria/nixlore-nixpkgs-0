From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guppy3: 3.1.6 -> 3.1.7
Date: Sat, 16 May 2026 10:46:13 +0000
Message-ID: <520807.patch.54b9a4ce534a@nixpkgs.nixlore.dev>
In-Reply-To: <520807@nixpkgs.nixlore.dev>
References: <520807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520807/commits/54b9a4ce534a7bd1d1d0ea54c6856493310750ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guppy3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
index 1e3c8857a172..836f7c782ebd 100644
--- a/pkgs/development/python-modules/guppy3/default.nix
+++ b/pkgs/development/python-modules/guppy3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "guppy3";
-  version = "3.1.6";
+  version = "3.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhuyifei1999";
     repo = "guppy3";
     tag = "v${version}";
-    hash = "sha256-9pswuHLCxb/zLtyWfIRDmNPLFPamF4Ybb+7TbLf38fU=";
+    hash = "sha256-/vu47Mzi4q1g6JOoM01j/V1SDNMSJlP/ohuip5t+GtE=";
   };
 
   build-system = [ setuptools ];

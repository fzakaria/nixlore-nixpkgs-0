From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linuxpy: 0.24.0 -> 0.25.0
Date: Fri, 21 Aug 2026 23:28:25 +0000
Message-ID: <555235.patch.2852a01ddcb1@nixpkgs.nixlore.dev>
In-Reply-To: <555235@nixpkgs.nixlore.dev>
References: <555235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555235/commits/2852a01ddcb12c4b523355306b17893a347d1d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linuxpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
index e67d61ea51bc..1defd64f32ba 100644
--- a/pkgs/development/python-modules/linuxpy/default.nix
+++ b/pkgs/development/python-modules/linuxpy/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "linuxpy";
-  version = "0.24.0";
+  version = "0.25.0";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-K0RDTSjUklfoWaSDAmeiWqS1Gx0in5X3nQJa5/Gl0w4=";
+    sha256 = "sha256-eyNCkbq8YXah/iOWJPjhkH/IncX3OXgJNg5Q4FMcd1I=";
   };
 
   pythonImportsCheck = [ "linuxpy" ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elastic-transport_9: 9.2.1 -> 9.4.3
Date: Mon, 16 Nov 2026 01:29:40 +0000
Message-ID: <588839.patch.86f1388448f6@nixpkgs.nixlore.dev>
In-Reply-To: <588839@nixpkgs.nixlore.dev>
References: <588839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588839/commits/86f1388448f694887c387e2465c99762e8acbf9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elastic-transport/9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/9.nix b/pkgs/development/python-modules/elastic-transport/9.nix
index aac391b98cc6..ebe517d6df47 100644
--- a/pkgs/development/python-modules/elastic-transport/9.nix
+++ b/pkgs/development/python-modules/elastic-transport/9.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elastic-transport";
-  version = "9.2.1";
+  version = "9.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bbqLpVRgWAaK27Uy0ch1f1Y2T0C+zFjqyH7TsuIdQUs=";
+    hash = "sha256-1f42rBLJH/buHop4BfnlbwpQBJ0D5FSDo4ltIrUN+xA=";
   };
 
   build-system = [ setuptools ];

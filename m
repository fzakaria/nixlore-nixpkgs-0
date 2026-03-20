From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reptor: 0.34 -> 0.35
Date: Fri, 20 Mar 2026 13:17:53 +0000
Message-ID: <501636.patch.be0036ccf1a9@nixpkgs.nixlore.dev>
In-Reply-To: <501636@nixpkgs.nixlore.dev>
References: <501636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501636/commits/be0036ccf1a93b73cee05f39e75472459a5ec29f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reptor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index e3c5ea9642b1..a1bb99212ca6 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reptor";
-  version = "0.34";
+  version = "0.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Syslifters";
     repo = "reptor";
     tag = finalAttrs.version;
-    hash = "sha256-L4w9QWyj+NyImQKLKWfdosLl+qytPqa+eyRw6p/4GgA=";
+    hash = "sha256-tYfWUrY2KGC+z+X39TFhHGpn6L/tvGBIb5R1FbbGsEY=";
   };
 
   pythonRelaxDeps = true;

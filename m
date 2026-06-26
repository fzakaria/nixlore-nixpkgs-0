From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trsfile: 2.2.5 -> 2.2.6
Date: Fri, 26 Jun 2026 15:19:49 +0000
Message-ID: <535705.patch.0c9d35034e34@nixpkgs.nixlore.dev>
In-Reply-To: <535705@nixpkgs.nixlore.dev>
References: <535705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535705/commits/0c9d35034e34ee5995d3d7257adfe9dba56359f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trsfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trsfile/default.nix b/pkgs/development/python-modules/trsfile/default.nix
index 156a21d63ad8..c33bbb3e1050 100644
--- a/pkgs/development/python-modules/trsfile/default.nix
+++ b/pkgs/development/python-modules/trsfile/default.nix
@@ -9,13 +9,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "trsfile";
-  version = "2.2.5";
+  version = "2.2.6";
 
   src = fetchFromGitHub {
     owner = "Keysight";
     repo = "python-trsfile";
     tag = finalAttrs.version;
-    hash = "sha256-mY4L1FFg2wDWAGVadOca7GDffA05O3v317SCqHxt4F0=";
+    hash = "sha256-c56DvBezOPOTBoNnnP0NnpeKv5Gmf6usGrLwI4Qm3As=";
   };
 
   pyproject = true;

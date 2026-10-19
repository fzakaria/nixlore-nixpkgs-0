From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uploadserver: 6.0.3 -> 6.0.5
Date: Mon, 19 Oct 2026 16:26:47 +0000
Message-ID: <576041.patch.3738241b6fcb@nixpkgs.nixlore.dev>
In-Reply-To: <576041@nixpkgs.nixlore.dev>
References: <576041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576041/commits/3738241b6fcba0bb7b9dfb810cd35fdd0c4e535e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uploadserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
index 5c3fa9759fd6..c74917220245 100644
--- a/pkgs/development/python-modules/uploadserver/default.nix
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "uploadserver";
-  version = "6.0.3";
+  version = "6.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Densaugeo";
     repo = "uploadserver";
     tag = finalAttrs.version;
-    hash = "sha256-aG/s7C55QaAvOMFWrYKlDdjQFWljKBjal2Qe6j1/B/o=";
+    hash = "sha256-ZsjSjB/o2BEoTtmbNb79k5Ed4MFcvvG+SNgvJbDQudg=";
   };
 
   build-system = [ setuptools ];

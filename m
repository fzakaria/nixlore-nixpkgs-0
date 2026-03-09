From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.compliance-trestle: unpin cryptography
Date: Mon, 09 Mar 2026 02:37:11 +0000
Message-ID: <498101.patch.2761911c49a5@nixpkgs.nixlore.dev>
In-Reply-To: <498101@nixpkgs.nixlore.dev>
References: <498101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498101/commits/2761911c49a579ecf2f3cc1c6fa30c34bf9d431d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compliance-trestle/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
index 78c794c90583..48c80b490f20 100644
--- a/pkgs/development/python-modules/compliance-trestle/default.nix
+++ b/pkgs/development/python-modules/compliance-trestle/default.nix
@@ -71,6 +71,10 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "cryptography"
+  ];
+
   dependencies = [
     attrs
     cmarkgfm

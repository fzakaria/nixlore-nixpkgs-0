From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyads: 3.5.2 -> 3.6.0.dev1
Date: Fri, 17 Apr 2026 20:11:09 +0000
Message-ID: <511000.patch.948f467c4bf7@nixpkgs.nixlore.dev>
In-Reply-To: <511000@nixpkgs.nixlore.dev>
References: <511000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511000/commits/948f467c4bf7ff831df504a312967815e51436f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyads/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyads/default.nix b/pkgs/development/python-modules/pyads/default.nix
index 77b659a07b34..6f5c274e352f 100644
--- a/pkgs/development/python-modules/pyads/default.nix
+++ b/pkgs/development/python-modules/pyads/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyads";
-  version = "3.5.2";
+  version = "3.6.0.dev1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stlehmann";
     repo = "pyads";
     tag = version;
-    hash = "sha256-mXWLVWzgdWIDpzfBLITLz5olhitkcp/QDrlFj2YMYLw=";
+    hash = "sha256-lKU8Y7GkznlP1ecvMsELXpmlmFHL9/cTQGQNM1t6v8Y=";
   };
 
   build-system = [ setuptools ];

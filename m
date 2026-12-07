From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-duco-connectivity: 0.18.0 -> 0.19.0
Date: Mon, 07 Dec 2026 11:08:17 +0000
Message-ID: <598715.patch.b3218e86e6e1@nixpkgs.nixlore.dev>
In-Reply-To: <598715@nixpkgs.nixlore.dev>
References: <598715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598715/commits/b3218e86e6e176b4fdaaed8d07c65d5f895f53ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-duco-connectivity/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-duco-connectivity/default.nix b/pkgs/development/python-modules/python-duco-connectivity/default.nix
index 4698f0b4ee4b..79afba4b3c3b 100644
--- a/pkgs/development/python-modules/python-duco-connectivity/default.nix
+++ b/pkgs/development/python-modules/python-duco-connectivity/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-duco-connectivity";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldvdmeer";
     repo = "python-duco-connectivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q/91AfxLzdS6yOyOOPOUFkHAnF6Y/CAijRACsY5jDRs=";
+    hash = "sha256-GB0yrmIg6/4LLOyV/BKT/SzRaqZy4hgcaKSPGdidJic=";
   };
 
   build-system = [ setuptools ];

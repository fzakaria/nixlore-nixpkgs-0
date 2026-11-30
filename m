From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grandstream-home-api: 0.1.7 -> 0.1.8
Date: Mon, 30 Nov 2026 06:25:18 +0000
Message-ID: <595406.patch.aa2db47644c4@nixpkgs.nixlore.dev>
In-Reply-To: <595406@nixpkgs.nixlore.dev>
References: <595406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595406/commits/aa2db47644c4c7b88aaa4cd0d5fb2e4271581c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grandstream-home-api/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grandstream-home-api/default.nix b/pkgs/development/python-modules/grandstream-home-api/default.nix
index 0d73b5348f1d..0d950218d4d4 100644
--- a/pkgs/development/python-modules/grandstream-home-api/default.nix
+++ b/pkgs/development/python-modules/grandstream-home-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "grandstream-home-api";
-  version = "0.1.7";
+  version = "0.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wtxu-gs";
     repo = "grandstream_home_api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NBxd+TQkpWQ9g4EQJPleO32ve9IVUnWJUANvZtt4p04=";
+    hash = "sha256-YFyTn+zGidRbMCMM1scxOsRcA4jnuHtD+x7u8vpTBjA=";
   };
 
   build-system = [ hatchling ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.aioanylist: 1.0.3 -> 1.0.4
Date: Wed, 09 Dec 2026 16:42:23 +0000
Message-ID: <599916.patch.5f5bf3d4878d@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/5f5bf3d4878d2ec0a99bd6625a2b8949c87149af
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioanylist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioanylist/default.nix b/pkgs/development/python-modules/aioanylist/default.nix
index d93b9a220ccd..aa883b37a7bf 100644
--- a/pkgs/development/python-modules/aioanylist/default.nix
+++ b/pkgs/development/python-modules/aioanylist/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioanylist";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BookCatKid";
     repo = "aioanylist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k+ZhiGJC1Aggdpgq1h5D/okJuD3fXsQpkz40OEohC4o=";
+    hash = "sha256-G/rFYhjNVSZHjy7C0vPWhkEYvi8zwbOXpVsOVGJEFO0=";
   };
 
   build-system = [ setuptools ];

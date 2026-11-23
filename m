From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchline-extended: 1.1.2 -> 1.3.1
Date: Mon, 23 Nov 2026 08:19:28 +0000
Message-ID: <592011.patch.ff3745dae308@nixpkgs.nixlore.dev>
In-Reply-To: <592011@nixpkgs.nixlore.dev>
References: <592011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592011/commits/ff3745dae30828317b598e70c765b0df53178876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytouchline-extended/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index 699625b5682d..51a2c6c63a47 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytouchline-extended";
-  version = "1.1.2";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = finalAttrs.version;
-    hash = "sha256-sIrHvC+IkJWgNksgS5lB4IFP37xggVypMLmGjjLlaVQ=";
+    hash = "sha256-96kdzMwMVm2mxdVjofolJSriyDznaniw/1AinDC5bGE=";
   };
 
   postPatch = ''

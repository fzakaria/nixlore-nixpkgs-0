From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchline-extended: 1.3.1 -> 1.4.0
Date: Thu, 03 Dec 2026 07:13:40 +0000
Message-ID: <596934.patch.23f9500f74b7@nixpkgs.nixlore.dev>
In-Reply-To: <596934@nixpkgs.nixlore.dev>
References: <596934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596934/commits/23f9500f74b76a44c8a2905e9333f6250e21a11b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytouchline-extended/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index 51a2c6c63a47..a2bb4b8d1cbb 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytouchline-extended";
-  version = "1.3.1";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = finalAttrs.version;
-    hash = "sha256-96kdzMwMVm2mxdVjofolJSriyDznaniw/1AinDC5bGE=";
+    hash = "sha256-SV2g2ZK7HBrnKu4yYHnRIV8dCksMLHwiKweNLvMj7LE=";
   };
 
   postPatch = ''

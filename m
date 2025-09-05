From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] otterwiki: 2.20.5 -> 2.20.6
Date: Fri, 05 Sep 2025 20:17:34 +0000
Message-ID: <440513.patch.28a4aacb93a4@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/28a4aacb93a4296449c5b8b9b28ed37a2543a6db
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otterwiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
index d94c436b3d19..179ac7916282 100644
--- a/pkgs/by-name/ot/otterwiki/package.nix
+++ b/pkgs/by-name/ot/otterwiki/package.nix
@@ -12,7 +12,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "otterwiki";
-  version = "2.20.5";
+  version = "2.20.6";
   __structuredAttrs = true;
   pyproject = true;
 
@@ -20,7 +20,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "redimp";
     repo = "otterwiki";
     tag = "v${version}";
-    hash = "sha256-Yov80c5LjofVMh45uz4gVUF7nTiy/tNB9wEyVM/ppro=";
+    hash = "sha256-eb5Ugq3dAqeJ34Twq1fuWjmfxFFeGTHAeZ/EGdpFX+o=";
   };
 
   build-system = with python.pkgs; [ setuptools ];

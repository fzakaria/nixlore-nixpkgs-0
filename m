From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.edalize: 0.6.1 -> 0.6.8
Date: Sat, 04 Oct 2025 10:08:26 +0000
Message-ID: <448495.patch.662ce007cc93@nixpkgs.nixlore.dev>
In-Reply-To: <448495@nixpkgs.nixlore.dev>
References: <448495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448495/commits/662ce007cc937dc10682e849ff19cef22e59e1ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/edalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/edalize/default.nix b/pkgs/development/python-modules/edalize/default.nix
index 155e90561207..af8a43f7c8bd 100644
--- a/pkgs/development/python-modules/edalize/default.nix
+++ b/pkgs/development/python-modules/edalize/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "edalize";
-  version = "0.6.1";
+  version = "0.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "olofk";
     repo = "edalize";
     tag = "v${version}";
-    hash = "sha256-5c3Szq0tXQdlyzFTFCla44qB/O6RK8vezVOaFOv8sw4=";
+    hash = "sha256-FQ2SGshzWrZdGEF46ENM2OIBgDSADTJFki5xyiakohI=";
   };
 
   postPatch = ''

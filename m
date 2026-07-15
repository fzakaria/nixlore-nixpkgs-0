From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.napari: 0.7.1 -> 0.8.0
Date: Wed, 15 Jul 2026 01:06:03 +0000
Message-ID: <542021.patch.99553eb2d1e4@nixpkgs.nixlore.dev>
In-Reply-To: <542021@nixpkgs.nixlore.dev>
References: <542021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542021/commits/99553eb2d1e45a5ba252fb43ac65ca576d16a6ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index f8f4dcf6ab6f..74719c890f3e 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -58,14 +58,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "napari";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BRRJHVcCqxlOPN4kA5B0X9SOY4SiKgnBb7ov1m6aiZY=";
+    hash = "sha256-BDT/2Vp2/0Wd927LnqWH9zr7Y6s5Y/jl4lkvLzEOoWw=";
   };
 
   postPatch = ''

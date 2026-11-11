From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yeelight: 0.7.16 -> 0.7.17
Date: Wed, 11 Nov 2026 19:44:35 +0000
Message-ID: <586880.patch.3feff41f1523@nixpkgs.nixlore.dev>
In-Reply-To: <586880@nixpkgs.nixlore.dev>
References: <586880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586880/commits/3feff41f15237e01c1b3657af27e00513bf805f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yeelight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yeelight/default.nix b/pkgs/development/python-modules/yeelight/default.nix
index 8f1e44e38a4c..5f33891965d3 100644
--- a/pkgs/development/python-modules/yeelight/default.nix
+++ b/pkgs/development/python-modules/yeelight/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "yeelight";
-  version = "0.7.16";
+  version = "0.7.17";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "stavros";
     repo = "python-yeelight";
     tag = "v${version}";
-    hash = "sha256-WLEXTDVcSpGCmfEI31cQXGf9+4EIUCkcaeaj25f4ERU=";
+    hash = "sha256-TrajX5a67MJhtixjnnCJ4aw5NleNHg0gwAORz0NaXiU=";
   };
 
   build-system = [ flit-core ];

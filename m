From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarp: 4.0.0 -> 4.0.2
Date: Wed, 09 Sep 2026 17:18:45 +0000
Message-ID: <561667.patch.1546a574d378@nixpkgs.nixlore.dev>
In-Reply-To: <561667@nixpkgs.nixlore.dev>
References: <561667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561667/commits/1546a574d3782d753199c5b2a3e1f4910c5fabae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarp/package.nix b/pkgs/by-name/ya/yarp/package.nix
index 3ff669de4a50..4df5367c9723 100644
--- a/pkgs/by-name/ya/yarp/package.nix
+++ b/pkgs/by-name/ya/yarp/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yarp";
-  version = "4.0.0";
+  version = "4.0.2";
   src = fetchFromGitHub {
     owner = "robotology";
     repo = "yarp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-na823w5nRNbxcmdmaceoTIuUbCBNPIEjWMMMReKRTUg=";
+    hash = "sha256-psXd+7BqK8/OvK459i3m2+0rwYgi0bu7bgaLXgL3xmo=";
   };
 
   nativeBuildInputs = [ cmake ];

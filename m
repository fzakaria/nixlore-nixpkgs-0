From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-argos: 1.19.1 -> 1.19.5
Date: Wed, 30 Sep 2026 09:27:18 +0000
Message-ID: <568548.patch.f72a574cfb03@nixpkgs.nixlore.dev>
In-Reply-To: <568548@nixpkgs.nixlore.dev>
References: <568548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568548/commits/f72a574cfb037df5a5c1432f9224baf18dced30e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mopidy-argos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mopidy-argos/package.nix b/pkgs/by-name/mo/mopidy-argos/package.nix
index 744a991e73fb..c054c7af7fc7 100644
--- a/pkgs/by-name/mo/mopidy-argos/package.nix
+++ b/pkgs/by-name/mo/mopidy-argos/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "mopidy-argos";
-  version = "1.19.1";
+  version = "1.19.5";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "orontee";
     repo = "argos";
     tag = "v${version}";
-    hash = "sha256-7H+4bISOm7tdv8JLOSee+hof9zjR8gRpaBFYWeD8mBw=";
+    hash = "sha256-ijBAC1iobb64NPbvg/b1NIp/rXZpTemE0ewLVs4DFvM=";
   };
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py

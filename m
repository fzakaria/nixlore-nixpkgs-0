From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycdio: 2.1.1-unstable-2024-02-26 -> 2.1.1-unstable-2026-10-25
Date: Wed, 28 Oct 2026 13:34:49 +0000
Message-ID: <580058.patch.3d2650fd6920@nixpkgs.nixlore.dev>
In-Reply-To: <580058@nixpkgs.nixlore.dev>
References: <580058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580058/commits/3d2650fd69204d9cb180b3d68efe4e1bb5dac7e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
index 4449da9a848d..1ae084a11785 100644
--- a/pkgs/development/python-modules/pycdio/default.nix
+++ b/pkgs/development/python-modules/pycdio/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycdio";
-  version = "2.1.1-unstable-2024-02-26";
+  version = "2.1.1-unstable-2026-10-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "pycdio";
-    rev = "806c6a2eeeeb546055ce2ac9a0ae6a14ea53ae35"; # no tag for this version (yet)
-    hash = "sha256-bOm82mBUIaw4BGHj3Y24Fv5+RfAew+Ma1u4QENXoRiU=";
+    rev = "4f681f1148885f4417abc3797772eed1ddb865ea"; # no tag for this version (yet)
+    hash = "sha256-GZRvP3UyT86WRrDdAXX0Vijk48hXI9N+vfjOEIpXN7g=";
   };
 
   preConfigure = ''

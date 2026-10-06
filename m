From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.voip-utils: 0.4.3 -> 0.5.0
Date: Tue, 06 Oct 2026 06:40:42 +0000
Message-ID: <570784.patch.8e80c06be888@nixpkgs.nixlore.dev>
In-Reply-To: <570784@nixpkgs.nixlore.dev>
References: <570784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570784/commits/8e80c06be888ba6c0fd7f52871a83f30afeefa5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/voip-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
index 4086ad21f485..46e7778ae788 100644
--- a/pkgs/development/python-modules/voip-utils/default.nix
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "voip-utils";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "voip-utils";
     tag = "v${version}";
-    hash = "sha256-dbWkUYi48MGbFN1uW++aJbY8+yiyD+dX2dsow+ZVegY=";
+    hash = "sha256-m2fcBjmXwI2rCkmILgWdtCVb89Yj5SMaeKiXv2Ep9hg=";
   };
 
   postPatch = ''

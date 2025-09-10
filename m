From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bpython: 0.25 -> 0.26-dev
Date: Wed, 10 Sep 2025 05:40:59 +0000
Message-ID: <441676.patch.2ce24e8e55d1@nixpkgs.nixlore.dev>
In-Reply-To: <441676@nixpkgs.nixlore.dev>
References: <441676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441676/commits/2ce24e8e55d1ad1383a046a8d4d2a9668dffdd40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index 4635e357d368..e52073bc8b66 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "bpython";
-  version = "0.25";
+  version = "0.26-dev";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bpython";
     repo = "bpython";
     tag = version;
-    hash = "sha256-p5+IQiHNRRazqr+WRdx3Yw+ImG25tdZGLXvMf7woD9w=";
+    hash = "sha256-HvPdCi2GO6YiV5igH3gRV5it2kdU4+YQMN78S1Xaw7c=";
   };
 
   postPatch = ''

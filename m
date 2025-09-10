From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioamazondevices: 6.0.0 -> 6.2.6
Date: Wed, 10 Sep 2025 10:32:50 +0000
Message-ID: <441735.patch.c32ac7fd1e51@nixpkgs.nixlore.dev>
In-Reply-To: <441735@nixpkgs.nixlore.dev>
References: <441735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441735/commits/c32ac7fd1e517394956c44629d5af2f6575e9974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index 702b3787cd01..8c282f017785 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "aioamazondevices";
-  version = "6.0.0";
+  version = "6.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${version}";
-    hash = "sha256-PHgYyQInXT7gwgBnKm1FfEUiHygMCcPcFJk0zU5tWOc=";
+    hash = "sha256-TQLstpftuytXxU4LU+XQ/BdBwPNlEV4b5EvnTcI3JWc=";
   };
 
   build-system = [ poetry-core ];

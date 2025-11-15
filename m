From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ripe-atlas-cousteau: 2.0.0 -> 2.3.1
Date: Sat, 15 Nov 2025 20:08:07 +0000
Message-ID: <462031.patch.fb8592816363@nixpkgs.nixlore.dev>
In-Reply-To: <462031@nixpkgs.nixlore.dev>
References: <462031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462031/commits/fb8592816363c01ae037f81087daff034869175f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ripe-atlas-cousteau/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index 9b3b3a068b62..8ec8d4120bfa 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "ripe-atlas-cousteau";
-  version = "2.0.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RIPE-NCC";
     repo = "ripe-atlas-cousteau";
     tag = "v${version}";
-    hash = "sha256-z8ZXOiCVYughrbmXfnwtks7NPmYpII2BA0+8mr1cdSQ=";
+    hash = "sha256-LB7zKGIK0ju8lPc5aB/xZHUg9ABY34je2CFhXJpaIOY=";
   };
 
   pythonRelaxDeps = [ "websocket-client" ];

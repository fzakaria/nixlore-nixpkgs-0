From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nethsm: 3.0.0 -> 3.1.0
Date: Wed, 25 Nov 2026 23:02:08 +0000
Message-ID: <593332.patch.4a8966f4d3af@nixpkgs.nixlore.dev>
In-Reply-To: <593332@nixpkgs.nixlore.dev>
References: <593332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593332/commits/4a8966f4d3afc911ae0140b23b5d4ecff69d12b7
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v3.1.0
---
 pkgs/development/python-modules/nethsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nethsm/default.nix b/pkgs/development/python-modules/nethsm/default.nix
index 3f7d6b555a97..6223dcfb51d3 100644
--- a/pkgs/development/python-modules/nethsm/default.nix
+++ b/pkgs/development/python-modules/nethsm/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "nethsm";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nethsm-sdk-py";
     tag = "v${version}";
-    hash = "sha256-kOZ/kNvYlnKi/ojv4b4ZGmNZqARZPAT0g12xi6gw39E=";
+    hash = "sha256-VdkCSgJu/FyvtOfJ6n6DMHzl0QHweLvc1oL93euucLQ=";
   };
 
   pythonRelaxDeps = true;

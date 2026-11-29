From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nethsm: 3.0.0 -> 3.1.0
Date: Sun, 29 Nov 2026 17:59:17 +0000
Message-ID: <595152.patch.c2110e08166e@nixpkgs.nixlore.dev>
In-Reply-To: <595152@nixpkgs.nixlore.dev>
References: <595152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595152/commits/c2110e08166ebf0facd4336a7ef6569854823a8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nethsm-sdk-py/releases/tag/v3.1.0

(cherry picked from commit 4a8966f4d3afc911ae0140b23b5d4ecff69d12b7)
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

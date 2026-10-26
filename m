From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stable-baselines3: 2.9.0 -> 2.9.2
Date: Mon, 26 Oct 2026 23:31:14 +0000
Message-ID: <579433.patch.024c9ba7fb0e@nixpkgs.nixlore.dev>
In-Reply-To: <579433@nixpkgs.nixlore.dev>
References: <579433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579433/commits/024c9ba7fb0ee998c79db6c366076e0b0c8d02d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/stable-baselines3/compare/v2.9.0...v2.9.2

Changelog: https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.9.2
---
 pkgs/development/python-modules/stable-baselines3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index b75d6a126581..ebb23c7229bb 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -24,7 +24,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "stable-baselines3";
-  version = "2.9.0";
+  version = "2.9.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DLR-RM";
     repo = "stable-baselines3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vKbILFjQuD2gAkl3J3RA/vEo5UYqWttJ99kZdlEsqkY=";
+    hash = "sha256-OCJiWsnUeaQ7yz0R+DmmYR76tOuzEQYHn3dSDpVRMBk=";
   };
 
   build-system = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.deepspeed: 0.19.5 -> 0.19.6
Date: Sat, 29 Aug 2026 06:16:08 +0000
Message-ID: <557615.patch.998884a94e06@nixpkgs.nixlore.dev>
In-Reply-To: <557615@nixpkgs.nixlore.dev>
References: <557615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557615/commits/998884a94e06fb457a860c9e9de4cf6356fc12a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepspeed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index d5611c3f13a4..e707d86c3090 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -51,7 +51,7 @@ in
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "deepspeed";
-  version = "0.19.5";
+  version = "0.19.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -60,7 +60,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "DeepSpeed";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-OIy8AehiwKhbdWrWslwc3yimAH4QYobhgg/inkHDx/U=";
+    hash = "sha256-ospqxEo/UVt9eRolFZkNKnNnG02I+LWpEKXXJvjrH6Q=";
   };
 
   postPatch = ''

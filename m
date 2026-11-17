From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trimesh: 5.2.0 -> 5.2.1
Date: Tue, 17 Nov 2026 10:31:34 +0000
Message-ID: <589450.patch.72eda84d38de@nixpkgs.nixlore.dev>
In-Reply-To: <589450@nixpkgs.nixlore.dev>
References: <589450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589450/commits/72eda84d38ded3937557ce2e2c529c457418881a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 68fa5014f2d3..8d06ce6388b0 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trimesh";
-  version = "5.2.0";
+  version = "5.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikedh";
     repo = "trimesh";
     tag = finalAttrs.version;
-    hash = "sha256-qqIYHvJvmp+quAHzAaynKOg/s49hrCYsY6h7K1WCXX0=";
+    hash = "sha256-ghbJy+UO8bqpWeEBR4BeGYh4KcXjPVpuBgePn0gwrzo=";
   };
 
   build-system = [ setuptools ];

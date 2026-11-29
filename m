From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trimesh: 5.2.1 -> 5.2.2
Date: Sun, 29 Nov 2026 02:00:49 +0000
Message-ID: <594840.patch.5359ca8795a4@nixpkgs.nixlore.dev>
In-Reply-To: <594840@nixpkgs.nixlore.dev>
References: <594840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594840/commits/5359ca8795a405595d796eafced1619c956ed682
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 8d06ce6388b0..95111e945a87 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trimesh";
-  version = "5.2.1";
+  version = "5.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mikedh";
     repo = "trimesh";
     tag = finalAttrs.version;
-    hash = "sha256-ghbJy+UO8bqpWeEBR4BeGYh4KcXjPVpuBgePn0gwrzo=";
+    hash = "sha256-MCoxY2TXK1XLceLZmKNxFhwmlrWC8yfQuRzT9hnFABE=";
   };
 
   build-system = [ setuptools ];

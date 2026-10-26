From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kmock: 0.7 -> 0.8
Date: Mon, 26 Oct 2026 10:47:52 +0000
Message-ID: <579173.patch.7bf35b87aa76@nixpkgs.nixlore.dev>
In-Reply-To: <579173@nixpkgs.nixlore.dev>
References: <579173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579173/commits/7bf35b87aa766ea2e4809297a1eb0f36975265b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kmock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kmock/default.nix b/pkgs/development/python-modules/kmock/default.nix
index 55f230c80dd9..627e23b2b85c 100644
--- a/pkgs/development/python-modules/kmock/default.nix
+++ b/pkgs/development/python-modules/kmock/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kmock";
-  version = "0.7";
+  version = "0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "kmock";
     tag = finalAttrs.version;
-    hash = "sha256-XXJEqAIK+k+6M0mfClboQLP3D/l1u06DTJzAH10LFps=";
+    hash = "sha256-nqTSZgpURCS3Zg3RKa2URkNdP7HGPCgq57EupUd0Xdo=";
   };
 
   build-system = [

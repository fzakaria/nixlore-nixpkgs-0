From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tika: 3.3.2 -> 3.4.0
Date: Sun, 15 Nov 2026 23:30:23 +0000
Message-ID: <588799.patch.08a3649e4f00@nixpkgs.nixlore.dev>
In-Reply-To: <588799@nixpkgs.nixlore.dev>
References: <588799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588799/commits/08a3649e4f00bd59491863f92f1a8249a0704ef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tika/default.nix b/pkgs/development/python-modules/tika/default.nix
index 717cfbaaa771..b3d4ce64cdcb 100644
--- a/pkgs/development/python-modules/tika/default.nix
+++ b/pkgs/development/python-modules/tika/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tika";
-  version = "3.3.2";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-RopTAiSRYjUfZc/gVjLThpwDUNcmrvgqdeewT6XKyKs=";
+    hash = "sha256-Xoq88QCmElU6ezFn3QgR39cGHeSLZjtZHpgTH3OHtlM=";
   };
 
   build-system = [ setuptools ];

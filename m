From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycrdt-websocket: 0.16.8 -> 0.16.9
Date: Fri, 13 Nov 2026 00:22:36 +0000
Message-ID: <587440.patch.3d4b7b277e7f@nixpkgs.nixlore.dev>
In-Reply-To: <587440@nixpkgs.nixlore.dev>
References: <587440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587440/commits/3d4b7b277e7f5e8275721a2d4fffacbad9b08830
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycrdt-websocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index c087038436c2..80fae14f7e63 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycrdt-websocket";
-  version = "0.16.8";
+  version = "0.16.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "y-crdt";
     repo = "pycrdt-websocket";
     tag = finalAttrs.version;
-    hash = "sha256-kovH35Ho3Rx4AymG7FXvBpKKgPM7LVL2YjkK3oNkgmU=";
+    hash = "sha256-g0m6uwWY9QDGDkued1GAlskmwaLHAYB+66UsKl5AZFg=";
   };
 
   build-system = [ hatchling ];

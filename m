From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.preshed: 3.0.12 -> 3.0.13
Date: Fri, 03 Apr 2026 14:50:33 +0000
Message-ID: <506319.patch.5d6ce8967447@nixpkgs.nixlore.dev>
In-Reply-To: <506319@nixpkgs.nixlore.dev>
References: <506319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506319/commits/5d6ce89674476d6ac6344a7c44f154994d65f17f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/preshed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index f2864641e1e5..cebbc5800b47 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "preshed";
-  version = "3.0.12";
+  version = "3.0.13";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tz+ai1TuHURSnMYBg1aJbP+T1I91XynBNHNNk3HA1oU=";
+    hash = "sha256-119xi7/ZfpkveCfg+n+vapG92cki1bqktQ1icxOWy4k=";
   };
 
   nativeBuildInputs = [ cython ];

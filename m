From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymunk: 7.3.0 -> 7.4.0
Date: Thu, 25 Jun 2026 03:47:10 +0000
Message-ID: <535132.patch.37c0dee5b75e@nixpkgs.nixlore.dev>
In-Reply-To: <535132@nixpkgs.nixlore.dev>
References: <535132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535132/commits/37c0dee5b75e4bea39ed51cf54c783f99ce952c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
index ce8176d14574..a2b3e2d7a233 100644
--- a/pkgs/development/python-modules/pymunk/default.nix
+++ b/pkgs/development/python-modules/pymunk/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pymunk";
-  version = "7.3.0";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ed50/c5o9HUUwubljvVQKgu2i6HDx35ONZuqRm6dTBY=";
+    hash = "sha256-VcrjPGBSPpEgrJAEoHTqRyrzb3oL5yvE9Lk7JXh8Vok=";
   };
 
   nativeBuildInputs = [ cffi ];

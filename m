From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deep-chainmap: 0.1.3 -> 0.2.0
Date: Mon, 08 Jun 2026 04:45:14 +0000
Message-ID: <529383.patch.f4c66768c8e9@nixpkgs.nixlore.dev>
In-Reply-To: <529383@nixpkgs.nixlore.dev>
References: <529383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529383/commits/f4c66768c8e91d1c5b143b206139917dca133b78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-chainmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index f32feba1aaa3..be67bf1198f1 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "deep-chainmap";
-  version = "0.1.3";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "deep_chainmap";
     inherit version;
-    hash = "sha256-Cw6Eiey501mzeigfdwnMuZH28abG4rcoACUGlmkzECA=";
+    hash = "sha256-lrCg6GGxjq/Y3t1c1HpJuaP+XVvVrOcB5aVaem5E/I8=";
   };
 
   build-system = [ flit-core ];

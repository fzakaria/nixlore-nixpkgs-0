From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlite-core: 0.8.7 -> 0.9.0b1
Date: Wed, 08 Jul 2026 12:42:56 +0000
Message-ID: <539592.patch.e350c160bf5a@nixpkgs.nixlore.dev>
In-Reply-To: <539592@nixpkgs.nixlore.dev>
References: <539592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539592/commits/e350c160bf5aacaa95dffe2faacb44051f440a60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlite-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index 8a956f5ba8d2..ad8e2d1b1440 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlite-core";
-  version = "0.8.7";
+  version = "0.9.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlite";
     repo = "jupyterlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NhEASYiPdu/lkBUCiH4nVI6iEBb9v3Djs/9N+BovfgA=";
+    hash = "sha256-XdsnRCQw1aX52PAXiLQpTUdnMNPK/GNJL9dgjQ/lIAs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/jupyterlite-core";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.turbohtml: 1.16.3 -> 1.16.5
Date: Mon, 23 Nov 2026 23:01:29 +0000
Message-ID: <592316.patch.04dcc5ed73e1@nixpkgs.nixlore.dev>
In-Reply-To: <592316@nixpkgs.nixlore.dev>
References: <592316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592316/commits/04dcc5ed73e117fc34f358085b5b0c727d986c50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/turbohtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/turbohtml/default.nix b/pkgs/development/python-modules/turbohtml/default.nix
index cfc82ce14f18..f4c23ce16338 100644
--- a/pkgs/development/python-modules/turbohtml/default.nix
+++ b/pkgs/development/python-modules/turbohtml/default.nix
@@ -30,14 +30,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "turbohtml";
-  version = "1.16.3";
+  version = "1.16.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "turbohtml";
     tag = finalAttrs.version;
-    hash = "sha256-gvkHxP1+XSCwxhu7SmkAC6WxRrjrbmroCdzYYdNtaqc=";
+    hash = "sha256-UhGdE/hX5djJunYsUHXdt+KjJnESmbcWTwI0DGRqbC0=";
   };
 
   postPatch = ''

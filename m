From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.beets: 2.6.2 -> 2.7.0
Date: Sun, 08 Mar 2026 00:40:47 +0000
Message-ID: <497752.patch.ab4ac3f3b747@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752/commits/ab4ac3f3b7477b763a2c085a1e1b228ab806da05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index fa41be45ee56..3844f508c6f7 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -113,12 +113,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.6.2";
+  version = "2.7.0";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1euYkoM66gnElCbgCgIpj1waq1QvHApUgioJTbSQJ0U=";
+    hash = "sha256-WqgzrppYJtoV0vmwHSwVpVlu5z+LROcsBXBIV3oAn48=";
   };
   pyproject = true;
   # Waiting for https://github.com/beetbox/beets/pull/6267

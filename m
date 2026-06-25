From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libusbsio: 2.2.0 -> 2.2.1
Date: Thu, 25 Jun 2026 06:31:19 +0000
Message-ID: <535154.patch.25fdef4a8b83@nixpkgs.nixlore.dev>
In-Reply-To: <535154@nixpkgs.nixlore.dev>
References: <535154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535154/commits/25fdef4a8b83f53040a80d9a73f12ef83d229d38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libusbsio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
index b4ff453b8be1..c7a4c7aab7f0 100644
--- a/pkgs/development/python-modules/libusbsio/default.nix
+++ b/pkgs/development/python-modules/libusbsio/default.nix
@@ -10,12 +10,12 @@ buildPythonPackage (finalAttrs: {
   pname = "libusbsio";
   # If the versions come back into sync switch back to inheriting from c lib
   # inherit (libusbsio) version;
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-zs4LXyTQzrUrepp4ZEI+0rEq5F1BAXFmGaE85KLIqwA=";
+    hash = "sha256-ZccYDX93F2cNjDwyDxo/RdXHO7E8ZXZ5D8GngY44AlQ=";
   };
 
   # The source includes both the python module directly and also prebuilt binaries

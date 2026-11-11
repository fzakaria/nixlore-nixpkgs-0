From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyperf: 2.10.0 -> 2.11.0
Date: Wed, 11 Nov 2026 05:49:00 +0000
Message-ID: <586571.patch.a72b7ae9fa48@nixpkgs.nixlore.dev>
In-Reply-To: <586571@nixpkgs.nixlore.dev>
References: <586571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586571/commits/a72b7ae9fa4861a47a2ea2aa0b3cf5231d2bbafd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyperf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
index 3687b845235c..c14a5fa9a45f 100644
--- a/pkgs/development/python-modules/pyperf/default.nix
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyperf";
-  version = "2.10.0";
+  version = "2.11.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyperf";
     inherit (finalAttrs) version;
-    hash = "sha256-3ZPM/aeSFHJSk+lfH6bgDLSmStzxMmA5SG1OH5HKqmI=";
+    hash = "sha256-5TgTotl9xaiXYM9mDb0bahQlWPy20ys1KcimstA9vfg=";
   };
 
   nativeBuildInputs = [ setuptools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-xbom-lib: 6.0.0b3 -> 6.0.0b5
Date: Wed, 12 Nov 2025 16:39:36 +0000
Message-ID: <460978.patch.a25b3a78a7f1@nixpkgs.nixlore.dev>
In-Reply-To: <460978@nixpkgs.nixlore.dev>
References: <460978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460978/commits/a25b3a78a7f10e92e5b93d4abc99146b4f3a8cc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ds-xbom-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-xbom-lib/default.nix b/pkgs/development/python-modules/ds-xbom-lib/default.nix
index 20464510118e..c903f2e0a20f 100644
--- a/pkgs/development/python-modules/ds-xbom-lib/default.nix
+++ b/pkgs/development/python-modules/ds-xbom-lib/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ds-xbom-lib";
-  version = "6.0.0b3";
+  version = "6.0.0b5";
   pyproject = true;
 
   # pypi because library is embedded into another project's repo
   src = fetchPypi {
     inherit version;
     pname = "ds_xbom_lib";
-    hash = "sha256-/L0AFAuIDzbyXwpg0bigy2AR4GT0RSdXrjPAEbEO7cI=";
+    hash = "sha256-IAqKqwetoQu1Fwb2tr4UjA3WztIIq5so/WE++Ov0VTw=";
   };
 
   build-system = [ setuptools ];

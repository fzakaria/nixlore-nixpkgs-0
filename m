From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soundcloud-v2: 1.6.0 -> 1.6.1
Date: Sun, 22 Feb 2026 18:37:23 +0000
Message-ID: <493092.patch.5adc6e8a91b1@nixpkgs.nixlore.dev>
In-Reply-To: <493092@nixpkgs.nixlore.dev>
References: <493092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493092/commits/5adc6e8a91b1275be31176f32f2f9b21ef20efd6
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/7x11x13/soundcloud.py/compare/v1.6.0...v1.6.1
---
 pkgs/development/python-modules/soundcloud-v2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/soundcloud-v2/default.nix b/pkgs/development/python-modules/soundcloud-v2/default.nix
index 7fccdfc6fb58..31b798c49168 100644
--- a/pkgs/development/python-modules/soundcloud-v2/default.nix
+++ b/pkgs/development/python-modules/soundcloud-v2/default.nix
@@ -10,12 +10,13 @@
 
 buildPythonPackage rec {
   pname = "soundcloud-v2";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-RiUTFGwP/J7HKcHGFvT3Kw3NM/gUeMZCB/Jl8HLngkM=";
+    inherit version;
+    pname = "soundcloud_v2";
+    hash = "sha256-tmRueIOpmGqSvftsre2cplRTiZ+QUX5H7PgtIcoK5ic=";
   };
 
   nativeBuildInputs = [ setuptools ];

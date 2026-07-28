From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.7.10.20260711 -> 2026.7.19.20260720
Date: Tue, 28 Jul 2026 04:07:38 +0000
Message-ID: <546544.patch.4f9caf70e013@nixpkgs.nixlore.dev>
In-Reply-To: <546544@nixpkgs.nixlore.dev>
References: <546544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546544/commits/4f9caf70e0139801ed08530726166e62d3e6c8f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index a10e18231182..2ce28b0ca900 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.7.10.20260711";
+  version = "2026.7.19.20260720";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-mqGxQgYK3V1KT0IUbry3DgHnsniefORzJVMj88Xu3e0=";
+    hash = "sha256-SauCYb1G+iFSRbnLDS/tHBBW+9x2MwNxT2EyIIkJr88=";
   };
 
   build-system = [ setuptools ];

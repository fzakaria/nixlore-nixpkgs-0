From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-webencodings: 0.5.0.20251108 -> 0.5.0.20260408
Date: Sun, 12 Jul 2026 23:40:21 +0000
Message-ID: <541246.patch.3def5f9c6860@nixpkgs.nixlore.dev>
In-Reply-To: <541246@nixpkgs.nixlore.dev>
References: <541246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541246/commits/3def5f9c6860d288115c3f34d13dd11f6636e64f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-webencodings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index 976a306d7518..565c263d5e5b 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-webencodings";
-  version = "0.5.0.20251108";
+  version = "0.5.0.20260408";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
     inherit version;
-    hash = "sha256-I3jizszO09QbteITh1hue1MF4RUZ/GsGWcYp8jsuXeQ=";
+    hash = "sha256-KMWWYZ82fkPu45PYX2Po0v22h0xlSo1EHDf4r+KcbQ0=";
   };
 
   build-system = [ setuptools ];

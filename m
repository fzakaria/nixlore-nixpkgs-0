From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-gateway-oss: 0.0.30 -> 0.0.31
Date: Wed, 25 Nov 2026 15:27:16 +0000
Message-ID: <593130.patch.05f66872ed2d@nixpkgs.nixlore.dev>
In-Reply-To: <593130@nixpkgs.nixlore.dev>
References: <593130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593130/commits/05f66872ed2d95625d533f94bff7ac6f3e6aafa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
index de49bdfa5238..7b51367d8c78 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss";
-  version = "0.0.30";
+  version = "0.0.31";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss";
     inherit (finalAttrs) version;
-    hash = "sha256-Z/h4Ap+11sinnmOsYcm6l2rM6sjb1vBWi16jJjoi6gU=";
+    hash = "sha256-XngDNgRCL+8yTE22C7BabrMDQza4x4ktjmDgRijKm5Q=";
   };
 
   build-system = [ setuptools ];

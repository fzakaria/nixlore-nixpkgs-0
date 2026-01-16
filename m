From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-openapi-util: 0.2.2 -> 0.2.4
Date: Fri, 16 Jan 2026 16:26:03 +0000
Message-ID: <480742.patch.ad761a84779f@nixpkgs.nixlore.dev>
In-Reply-To: <480742@nixpkgs.nixlore.dev>
References: <480742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480742/commits/ad761a84779f070c6f6f4c342dfc30b0530585cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-openapi-util/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
index 3724867ec2a7..1658ac3f7335 100644
--- a/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "alibabacloud-openapi-util";
-  version = "0.2.2";
+  version = "0.2.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_openapi_util";
     inherit version;
-    hash = "sha256-67w5BvVUy0v49RPkPooz6Laj1KDvE2F6DhTD3ajvUqg=";
+    hash = "sha256-hwIrnct1k6YB96QMppgiesPMt3a1jLewa43H9RCZXDQ=";
   };
 
   build-system = [ setuptools ];

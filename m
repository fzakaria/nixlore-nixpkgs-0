From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-gateway-pop: 0.1.6 -> 0.1.7
Date: Sun, 29 Nov 2026 22:29:54 +0000
Message-ID: <595259.patch.4d6c5802e500@nixpkgs.nixlore.dev>
In-Reply-To: <595259@nixpkgs.nixlore.dev>
References: <595259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595259/commits/4d6c5802e500bc7d2f04c1a489bddaf0790a4f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-pop/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
index 42870a34514b..7dcf787b1b7b 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-pop";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_gateway_pop";
     inherit (finalAttrs) version;
-    hash = "sha256-SYdX+Psa/GqpYKlBz8NikkOA17wCGxi2BCfX5VXFXr0=";
+    hash = "sha256-bqhnZm7MmcTPrtu/poVAzxCtMR8oOnpuUiFCWkaT6lk=";
   };
 
   build-system = [ setuptools ];
